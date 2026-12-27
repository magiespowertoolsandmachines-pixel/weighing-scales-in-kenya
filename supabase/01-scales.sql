-- Weighing Scales Kenya additions: quote/contact/stock-alert requests and order tracking. Run once after 00-new-shop.sql.
create table public.web_requests (
  id uuid primary key default gen_random_uuid(),
  reference text not null unique,
  kind text not null check (kind in ('quote','contact','back_in_stock','warranty','return','problem')),
  name text not null check (char_length(name) between 2 and 80),
  phone text not null,
  email text,
  company text not null default '',
  kra_pin text not null default '',
  county text not null default '',
  location text not null default '',
  order_reference text not null default '',
  items jsonb not null default '[]'::jsonb,
  message text not null default '' check (char_length(message) <= 3000),
  status text not null default 'pending' check (status in ('pending','under_review','sent','accepted','declined','expired','converted','closed')),
  staff_notes text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index web_requests_created_idx on public.web_requests (created_at desc);
create index web_requests_phone_idx on public.web_requests (phone, created_at desc);
alter table public.web_requests enable row level security;
revoke all on public.web_requests from anon, authenticated;
grant select, insert, update, delete on public.web_requests to authenticated;
grant all on public.web_requests to service_role;
create policy staff_manage on public.web_requests for all to authenticated
  using (exists (select 1 from public.staff_members s where s.user_id = (select auth.uid())))
  with check (exists (select 1 from public.staff_members s where s.user_id = (select auth.uid())));
create trigger web_requests_touch before update on public.web_requests for each row execute function public.touch_updated_at();

-- Visitors send requests only through this function. It checks and trims every field and limits repeats.
create function public.submit_web_request(p jsonb) returns jsonb language plpgsql security definer set search_path to 'public' as $fn$
declare v_kind text := coalesce(p->>'kind','contact'); v_name text := btrim(coalesce(p->>'name','')); v_phone text := ke_phone(p->>'phone');
  v_email text := nullif(lower(btrim(coalesce(p->>'email',''))),''); v_ref text; v_items jsonb := '[]'::jsonb; it jsonb; pr record; n int := 0;
begin
  if v_kind not in ('quote','contact','back_in_stock','warranty','return','problem') then raise exception 'Unknown request type'; end if;
  if char_length(v_name) < 2 or char_length(v_name) > 80 then raise exception 'Please enter your name'; end if;
  if v_phone is null then raise exception 'Please enter a valid Kenyan phone number'; end if;
  if v_email is not null and v_email !~ '^[^@\s]+@[^@\s]+\.[a-z]{2,}$' then raise exception 'Please check your email address'; end if;
  if (select count(*) from web_requests where phone = v_phone and created_at > now() - interval '1 hour') >= 6
     or (select count(*) from web_requests where created_at > now() - interval '10 minutes') >= 60 then
    raise exception 'Too many requests. Please call or WhatsApp us instead';
  end if;
  if jsonb_typeof(p->'items') = 'array' then
    for it in select * from jsonb_array_elements(p->'items') loop
      n := n + 1; exit when n > 30;
      select name, slug into pr from products where slug = it->>'slug' and published and not is_demo;
      if pr.slug is not null then
        v_items := v_items || jsonb_build_object('slug', pr.slug, 'name', pr.name, 'qty',
          case when it->>'qty' ~ '^\d{1,4}$' then greatest((it->>'qty')::int, 1) else 1 end);
      end if;
    end loop;
  end if;
  if v_kind = 'quote' and jsonb_array_length(v_items) = 0 and char_length(btrim(coalesce(p->>'message',''))) < 5 then
    raise exception 'Add a product or tell us what you need to weigh'; end if;
  v_ref := case v_kind when 'quote' then 'QTE' else 'REQ' end || '-' || to_char(now() at time zone 'Africa/Nairobi','YYMMDD') || '-' || upper(substr(md5(gen_random_uuid()::text),1,5));
  insert into web_requests(reference,kind,name,phone,email,company,kra_pin,county,location,order_reference,items,message)
    values (v_ref,v_kind,v_name,v_phone,v_email,left(btrim(coalesce(p->>'company','')),120),left(btrim(coalesce(p->>'kra_pin','')),20),
      left(btrim(coalesce(p->>'county','')),40),left(btrim(coalesce(p->>'location','')),160),left(btrim(coalesce(p->>'order_reference','')),40),v_items,left(btrim(coalesce(p->>'message','')),3000));
  return jsonb_build_object('reference', v_ref);
end $fn$;
revoke all on function public.submit_web_request(jsonb) from public;
grant execute on function public.submit_web_request(jsonb) to anon, authenticated, service_role;

-- Order tracking: the order number AND the phone number used must both match. Returns no personal details.
create function public.track_order(p_reference text, p_phone text) returns jsonb language plpgsql stable security definer set search_path to 'public' as $fn$
declare o record;
begin
  select id, reference, status, payment_status, total, delivery_method, delivery_area, created_at into o from orders
    where reference = upper(btrim(p_reference)) and phone = ke_phone(p_phone) limit 1;
  if o.id is null then return null; end if;
  return jsonb_build_object('reference',o.reference,'status',o.status,'payment',o.payment_status,'total',o.total,'method',o.delivery_method,'area',o.delivery_area,'placed',o.created_at,
    'items',(select coalesce(jsonb_agg(jsonb_build_object('name',i.product_name,'qty',i.quantity)),'[]'::jsonb) from order_items i where i.order_id = o.id),
    'history',(select coalesce(jsonb_agg(jsonb_build_object('status',h.new_status,'at',h.created_at) order by h.created_at),'[]'::jsonb) from order_status_history h where h.order_id = o.id));
end $fn$;
revoke all on function public.track_order(text,text) from public;
grant execute on function public.track_order(text,text) to anon, authenticated, service_role;

-- Email the shop when a request arrives (same private token as order emails).
create function public.notify_web_request() returns trigger language plpgsql security definer set search_path to 'public','extensions' as $fn$
declare tok text;
begin
  select token into tok from ops_tokens where name = 'order-notify';
  if tok is not null then
    perform net.http_post(url := 'https://ufubyejxybgjfoifqqfz.supabase.co/functions/v1/order-notify', body := jsonb_build_object('request', new.reference),
      headers := jsonb_build_object('Content-Type','application/json','x-notify-token', tok), timeout_milliseconds := 15000);
  end if;
  return new;
exception when others then raise warning 'request email not queued: %', sqlerrm; return new;
end $fn$;
revoke all on function public.notify_web_request() from public, anon, authenticated;
create trigger web_requests_notify after insert on public.web_requests for each row execute function public.notify_web_request();

-- Product photos may also be files shipped with the site (/catalogue/...), so nothing else changes here.
