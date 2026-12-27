-- Clean shop schema: structure only, no data. Exported from a working shop, names made neutral.
-- Fill the placeholders first: python3 scripts/fill.py (see SKILL.md). Run once on a NEW, EMPTY Supabase project.
begin;
create extension if not exists pg_net with schema extensions;
set check_function_bodies = off;

-- 1. Tables
create table public.authors (
  id uuid default gen_random_uuid() not null,
  name text not null,
  slug text not null,
  bio text default ''::text not null,
  published boolean default false not null,
  created_at timestamp with time zone default now() not null
);
create table public.brands (
  id uuid default gen_random_uuid() not null,
  name text not null,
  created_at timestamp with time zone default now() not null,
  slug text,
  description text default ''::text not null,
  image_url text default ''::text not null,
  meta_title text default ''::text not null,
  meta_description text default ''::text not null,
  noindex boolean default false not null,
  canonical_url text default ''::text not null,
  og_image text default ''::text not null,
  updated_at timestamp with time zone default now() not null
);
create table public.business_contact (
  id uuid default gen_random_uuid() not null,
  name text default ''::text not null,
  email text default ''::text not null,
  phone text default ''::text not null,
  whatsapp text default ''::text not null,
  published boolean default false not null,
  created_at timestamp with time zone default now() not null
);
create table public.catalogue_public_reviews (
  id uuid not null,
  product_id uuid not null,
  rating smallint not null,
  review_text text not null,
  created_at timestamp with time zone default now() not null
);
create table public.catalogue_review_queue (
  id uuid default gen_random_uuid() not null,
  product_id uuid not null,
  rating smallint not null,
  review_text text not null,
  source_note text default ''::text not null,
  status text default 'pending'::text not null,
  created_at timestamp with time zone default now() not null,
  consent_confirmed boolean default false not null
);
create table public.categories (
  id uuid default gen_random_uuid() not null,
  name text not null,
  slug text not null,
  description text default ''::text not null,
  created_at timestamp with time zone default now() not null,
  parent_id uuid,
  legacy_path text,
  show_in_navigation boolean default true not null,
  meta_title text default ''::text not null,
  meta_description text default ''::text not null,
  noindex boolean default false not null,
  canonical_url text default ''::text not null,
  og_image text default ''::text not null,
  updated_at timestamp with time zone default now() not null
);
create table public.checkout_upsells (
  id uuid default gen_random_uuid() not null,
  product_id uuid not null,
  trigger_type text default 'always'::text not null,
  trigger_category_id uuid,
  trigger_product_id uuid,
  pitch text,
  discount_percent integer default 0 not null,
  sort integer default 0 not null,
  active boolean default true not null,
  created_at timestamp with time zone default now() not null,
  updated_at timestamp with time zone default now() not null
);
create table public.content_links (
  id uuid default gen_random_uuid() not null,
  source_slug text not null,
  target_slug text not null,
  anchor_text text default ''::text not null,
  created_at timestamp with time zone default now() not null
);
create table public.content_revisions (
  id uuid default gen_random_uuid() not null,
  page_id uuid not null,
  snapshot jsonb not null,
  created_at timestamp with time zone default now() not null
);
create table public.customers (
  id uuid default gen_random_uuid() not null,
  name text not null,
  email text,
  phone text,
  created_at timestamp with time zone default now() not null,
  auth_user_id uuid
);
create table public.document_items (
  id uuid default gen_random_uuid() not null,
  document_id uuid not null,
  description text not null,
  quantity integer not null,
  unit_price numeric(14,2) not null,
  created_at timestamp with time zone default now() not null
);
create table public.documents (
  id uuid default gen_random_uuid() not null,
  reference text not null,
  kind text not null,
  customer_id uuid,
  total numeric(14,2) default 0 not null,
  status text default 'draft'::text not null,
  created_at timestamp with time zone default now() not null,
  bill_to_name text default ''::text not null,
  bill_to_email text default ''::text not null,
  bill_to_phone text default ''::text not null,
  bill_to_address text default ''::text not null,
  issue_date date default CURRENT_DATE not null,
  due_date date,
  tax_rate numeric default 0 not null,
  subtotal numeric default 0 not null,
  notes text default ''::text not null,
  updated_at timestamp with time zone default now() not null
);
create table public.home_sections (
  id uuid default gen_random_uuid() not null,
  title text not null,
  body text default ''::text not null,
  link_path text default ''::text not null,
  link_label text default ''::text not null,
  "position" integer default 0 not null,
  published boolean default false not null,
  created_at timestamp with time zone default now() not null
);
create table public.inquiries (
  id uuid default gen_random_uuid() not null,
  user_id uuid default auth.uid() not null,
  subject text not null,
  message text not null,
  status text default 'new'::text not null,
  created_at timestamp with time zone default now() not null,
  reply_email text default ''::text not null
);
create table public.ops_tokens (
  name text not null,
  token text not null,
  created_at timestamp with time zone default now() not null
);
create table public.order_items (
  id uuid default gen_random_uuid() not null,
  order_id uuid not null,
  product_id uuid,
  quantity integer not null,
  unit_price numeric(14,2) not null,
  product_name text,
  product_slug text,
  list_price numeric,
  is_upsell boolean default false not null,
  upsell_id uuid
);
create table public.order_status_history (
  id uuid default gen_random_uuid() not null,
  order_id uuid not null,
  previous_status text not null,
  new_status text not null,
  created_at timestamp with time zone default now() not null
);
create table public.orders (
  id uuid default gen_random_uuid() not null,
  customer_id uuid,
  reference text not null,
  status text default 'pending'::text not null,
  total numeric(14,2) default 0 not null,
  created_at timestamp with time zone default now() not null,
  customer_name text,
  phone text,
  email text,
  delivery_method text,
  delivery_area text,
  delivery_address text,
  notes text,
  subtotal numeric default 0 not null,
  discount_total numeric default 0 not null,
  currency text default 'KES'::text not null,
  payment_status text default 'unpaid'::text not null,
  paid_at timestamp with time zone,
  source text default 'admin'::text not null,
  updated_at timestamp with time zone default now() not null
);
create table public.pages (
  id uuid default gen_random_uuid() not null,
  title text not null,
  slug text not null,
  body text default ''::text not null,
  published boolean default false not null,
  created_at timestamp with time zone default now() not null,
  content_type text default 'page'::text not null,
  meta_title text default ''::text not null,
  meta_description text default ''::text not null,
  noindex boolean default false not null,
  canonical_url text default ''::text not null,
  og_image text default ''::text not null,
  author_name text default ''::text not null,
  modified_at timestamp with time zone default now() not null,
  published_at timestamp with time zone,
  parent_slug text default ''::text not null,
  summary text default ''::text not null,
  faqs jsonb default '[]'::jsonb not null,
  scheduled_for timestamp with time zone,
  topic_cluster text default ''::text not null,
  cover_image text default ''::text not null,
  tags text[] default '{}'::text[] not null
);
create table public.payments (
  id uuid default gen_random_uuid() not null,
  order_id uuid not null,
  reference text not null,
  method text not null,
  status text default 'pending'::text not null,
  amount numeric(14,2) not null,
  created_at timestamp with time zone default now() not null,
  channel text,
  gateway text,
  gateway_response jsonb,
  paid_at timestamp with time zone
);
create table public.product_relationships (
  id uuid default gen_random_uuid() not null,
  product_id uuid not null,
  related_product_id uuid not null,
  relation_type text not null,
  created_at timestamp with time zone default now() not null
);
create table public.product_variations (
  id uuid default gen_random_uuid() not null,
  product_id uuid not null,
  sku text not null,
  attributes jsonb default '{}'::jsonb not null,
  price numeric(14,2) not null,
  stock integer default 0 not null,
  published boolean default false not null,
  created_at timestamp with time zone default now() not null
);
create table public.products (
  id uuid default gen_random_uuid() not null,
  name text not null,
  slug text not null,
  sku text not null,
  category_id uuid,
  brand_id uuid,
  description text default ''::text not null,
  price numeric(14,2) not null,
  stock integer default 0 not null,
  reorder_level integer default 5 not null,
  image_url text default ''::text not null,
  published boolean default false not null,
  created_at timestamp with time zone default now() not null,
  short_description text default ''::text not null,
  sale_price numeric(14,2),
  model_number text default ''::text not null,
  mpn text default ''::text not null,
  gtin text default ''::text not null,
  image_alt text default ''::text not null,
  features text default ''::text not null,
  benefits text default ''::text not null,
  specifications jsonb default '{}'::jsonb not null,
  applications text default ''::text not null,
  gallery jsonb default '[]'::jsonb not null,
  video_url text default ''::text not null,
  manual_url text default ''::text not null,
  datasheet_url text default ''::text not null,
  warranty_text text default ''::text not null,
  delivery_text text default ''::text not null,
  faqs jsonb default '[]'::jsonb not null,
  meta_title text default ''::text not null,
  meta_description text default ''::text not null,
  noindex boolean default false not null,
  canonical_url text default ''::text not null,
  og_image text default ''::text not null,
  featured boolean default false not null,
  verified_best_seller boolean default false not null,
  is_demo boolean default false not null,
  demo_visible boolean default false not null,
  new_arrival boolean default false not null,
  promo_label text,
  updated_at timestamp with time zone default now() not null,
  product_family text,
  variant_label text
);
create table public.resource_assets (
  id uuid default gen_random_uuid() not null,
  title text not null,
  description text default ''::text not null,
  asset_type text default 'reference'::text not null,
  url text not null,
  topic text default ''::text not null,
  published boolean default false not null,
  created_at timestamp with time zone default now() not null
);
create table public.return_cases (
  id uuid default gen_random_uuid() not null,
  order_id uuid not null,
  reference text not null,
  reason text not null,
  status text default 'open'::text not null,
  resolution text default ''::text not null,
  created_at timestamp with time zone default now() not null
);
create table public.seo_redirects (
  id uuid default gen_random_uuid() not null,
  source_path text not null,
  destination_path text not null,
  enabled boolean default false not null,
  created_at timestamp with time zone default now() not null
);
create table public.site_info_navigation (
  path text not null,
  "position" integer not null,
  enabled boolean default true not null
);
create table public.staff_members (
  user_id uuid not null,
  role text not null,
  created_at timestamp with time zone default now() not null
);
create table public.staff_work_items (
  id uuid default gen_random_uuid() not null,
  owner_id uuid not null,
  kind text not null,
  title text not null,
  body text default ''::text not null,
  status text default 'todo'::text not null,
  due_on date,
  created_at timestamp with time zone default now() not null
);
create table public.suppliers (
  id uuid default gen_random_uuid() not null,
  name text not null,
  email text,
  phone text,
  created_at timestamp with time zone default now() not null
);
create table public.topical_map (
  id uuid default gen_random_uuid() not null,
  topic text not null,
  cluster text default ''::text not null,
  intent text default ''::text not null,
  target_path text default ''::text not null,
  status text default 'planned'::text not null,
  notes text default ''::text not null,
  created_at timestamp with time zone default now() not null
);

-- 2. Keys and checks
alter table public.authors add constraint authors_pkey PRIMARY KEY (id);
alter table public.authors add constraint authors_slug_key UNIQUE (slug);
alter table public.brands add constraint brands_name_key UNIQUE (name);
alter table public.brands add constraint brands_pkey PRIMARY KEY (id);
alter table public.business_contact add constraint business_contact_pkey PRIMARY KEY (id);
alter table public.catalogue_public_reviews add constraint catalogue_public_reviews_pkey PRIMARY KEY (id);
alter table public.catalogue_review_queue add constraint catalogue_review_queue_pkey PRIMARY KEY (id);
alter table public.categories add constraint categories_name_key UNIQUE (name);
alter table public.categories add constraint categories_pkey PRIMARY KEY (id);
alter table public.categories add constraint categories_slug_key UNIQUE (slug);
alter table public.checkout_upsells add constraint checkout_upsells_pkey PRIMARY KEY (id);
alter table public.content_links add constraint content_links_pkey PRIMARY KEY (id);
alter table public.content_links add constraint content_links_source_slug_target_slug_key UNIQUE (source_slug, target_slug);
alter table public.content_revisions add constraint content_revisions_pkey PRIMARY KEY (id);
alter table public.customers add constraint customers_auth_user_id_key UNIQUE (auth_user_id);
alter table public.customers add constraint customers_pkey PRIMARY KEY (id);
alter table public.document_items add constraint document_items_pkey PRIMARY KEY (id);
alter table public.documents add constraint documents_pkey PRIMARY KEY (id);
alter table public.documents add constraint documents_reference_key UNIQUE (reference);
alter table public.home_sections add constraint home_sections_pkey PRIMARY KEY (id);
alter table public.inquiries add constraint inquiries_pkey PRIMARY KEY (id);
alter table public.ops_tokens add constraint ops_tokens_pkey PRIMARY KEY (name);
alter table public.order_items add constraint order_items_pkey PRIMARY KEY (id);
alter table public.order_status_history add constraint order_status_history_pkey PRIMARY KEY (id);
alter table public.orders add constraint orders_pkey PRIMARY KEY (id);
alter table public.orders add constraint orders_reference_key UNIQUE (reference);
alter table public.pages add constraint pages_pkey PRIMARY KEY (id);
alter table public.pages add constraint pages_slug_key UNIQUE (slug);
alter table public.payments add constraint payments_pkey PRIMARY KEY (id);
alter table public.payments add constraint payments_reference_key UNIQUE (reference);
alter table public.product_relationships add constraint product_relationships_pkey PRIMARY KEY (id);
alter table public.product_relationships add constraint product_relationships_product_id_related_product_id_relatio_key UNIQUE (product_id, related_product_id, relation_type);
alter table public.product_variations add constraint product_variations_pkey PRIMARY KEY (id);
alter table public.product_variations add constraint product_variations_sku_key UNIQUE (sku);
alter table public.products add constraint products_pkey PRIMARY KEY (id);
alter table public.products add constraint products_sku_key UNIQUE (sku);
alter table public.products add constraint products_slug_key UNIQUE (slug);
alter table public.resource_assets add constraint resource_assets_pkey PRIMARY KEY (id);
alter table public.return_cases add constraint return_cases_pkey PRIMARY KEY (id);
alter table public.return_cases add constraint return_cases_reference_key UNIQUE (reference);
alter table public.seo_redirects add constraint seo_redirects_pkey PRIMARY KEY (id);
alter table public.seo_redirects add constraint seo_redirects_source_path_key UNIQUE (source_path);
alter table public.site_info_navigation add constraint site_info_navigation_pkey PRIMARY KEY (path);
alter table public.staff_members add constraint staff_members_pkey PRIMARY KEY (user_id);
alter table public.staff_work_items add constraint staff_work_items_pkey PRIMARY KEY (id);
alter table public.suppliers add constraint suppliers_pkey PRIMARY KEY (id);
alter table public.topical_map add constraint topical_map_pkey PRIMARY KEY (id);
alter table public.staff_members add constraint staff_members_role_check CHECK ((role = ANY (ARRAY['superadmin'::text, 'admin'::text, 'staff'::text])));
alter table public.orders add constraint orders_payment_status_check CHECK ((payment_status = ANY (ARRAY['unpaid'::text, 'paid'::text, 'failed'::text, 'refunded'::text])));
alter table public.orders add constraint orders_status_check CHECK ((status = ANY (ARRAY['pending'::text, 'confirmed'::text, 'shipped'::text, 'completed'::text, 'cancelled'::text])));
alter table public.orders add constraint orders_total_check CHECK ((total >= (0)::numeric));
alter table public.pages add constraint pages_tags_limit CHECK ((cardinality(tags) <= 20));
alter table public.inquiries add constraint inquiries_message_check CHECK (((length(message) >= 1) AND (length(message) <= 4000)));
alter table public.inquiries add constraint inquiries_status_check CHECK ((status = ANY (ARRAY['new'::text, 'reviewed'::text, 'closed'::text])));
alter table public.inquiries add constraint inquiries_subject_check CHECK (((length(subject) >= 1) AND (length(subject) <= 150)));
alter table public.document_items add constraint document_items_description_check CHECK (((length(description) >= 1) AND (length(description) <= 500)));
alter table public.document_items add constraint document_items_quantity_check CHECK ((quantity > 0));
alter table public.document_items add constraint document_items_unit_price_check CHECK ((unit_price >= (0)::numeric));
alter table public.products add constraint catalogue_demo_private CHECK (((NOT is_demo) OR ((NOT published) AND noindex AND (NOT featured) AND (NOT verified_best_seller))));
alter table public.products add constraint demo_catalogue_stays_private CHECK (((sku !~~ 'DEMO-CAT-%'::text) OR ((published = false) AND (noindex = true) AND (featured = false) AND (verified_best_seller = false))));
alter table public.products add constraint demo_visibility_guard CHECK (((NOT demo_visible) OR (is_demo AND (NOT published) AND noindex)));
alter table public.products add constraint products_check CHECK (((sale_price >= (0)::numeric) AND (sale_price <= price)));
alter table public.products add constraint products_family_len CHECK ((((product_family IS NULL) OR ((char_length(product_family) >= 2) AND (char_length(product_family) <= 80))) AND ((variant_label IS NULL) OR ((char_length(variant_label) >= 1) AND (char_length(variant_label) <= 40)))));
alter table public.products add constraint products_price_check CHECK ((price >= (0)::numeric));
alter table public.products add constraint products_promo_label_len CHECK (((promo_label IS NULL) OR ((char_length(promo_label) >= 1) AND (char_length(promo_label) <= 24))));
alter table public.products add constraint products_reorder_level_check CHECK ((reorder_level >= 0));
alter table public.products add constraint products_stock_check CHECK ((stock >= 0));
alter table public.seo_redirects add constraint seo_redirects_check CHECK ((source_path <> destination_path));
alter table public.seo_redirects add constraint seo_redirects_destination_path_check CHECK (((destination_path ~ '^/[^/]'::text) AND (destination_path !~ '[[:space:]]'::text)));
alter table public.seo_redirects add constraint seo_redirects_source_path_check CHECK (((source_path ~ '^/[^/]'::text) AND (source_path !~ '[[:space:]]'::text)));
alter table public.product_relationships add constraint product_relationships_check CHECK ((product_id <> related_product_id));
alter table public.product_relationships add constraint product_relationships_relation_type_check CHECK ((relation_type = ANY (ARRAY['accessory'::text, 'spare_part'::text, 'related'::text, 'alternative'::text])));
alter table public.product_variations add constraint product_variations_price_check CHECK ((price >= (0)::numeric));
alter table public.product_variations add constraint product_variations_stock_check CHECK ((stock >= 0));
alter table public.content_links add constraint content_links_check CHECK ((source_slug <> target_slug));
alter table public.catalogue_public_reviews add constraint catalogue_public_reviews_rating_check CHECK (((rating >= 1) AND (rating <= 5)));
alter table public.catalogue_public_reviews add constraint catalogue_public_reviews_review_text_check CHECK (((length(TRIM(BOTH FROM review_text)) >= 1) AND (length(TRIM(BOTH FROM review_text)) <= 4000)));
alter table public.catalogue_review_queue add constraint approved_review_requires_verification CHECK (((status <> 'approved'::text) OR (consent_confirmed AND (length(TRIM(BOTH FROM source_note)) > 0))));
alter table public.catalogue_review_queue add constraint catalogue_review_queue_rating_check CHECK (((rating >= 1) AND (rating <= 5)));
alter table public.catalogue_review_queue add constraint catalogue_review_queue_review_text_check CHECK (((length(TRIM(BOTH FROM review_text)) >= 1) AND (length(TRIM(BOTH FROM review_text)) <= 4000)));
alter table public.catalogue_review_queue add constraint catalogue_review_queue_status_check CHECK ((status = ANY (ARRAY['pending'::text, 'approved'::text, 'rejected'::text])));
alter table public.return_cases add constraint return_cases_reason_check CHECK (((length(TRIM(BOTH FROM reason)) >= 1) AND (length(TRIM(BOTH FROM reason)) <= 2000)));
alter table public.return_cases add constraint return_cases_status_check CHECK ((status = ANY (ARRAY['open'::text, 'under_review'::text, 'resolved'::text, 'rejected'::text])));
alter table public.documents add constraint documents_due_after_issue CHECK (((due_date IS NULL) OR (due_date >= issue_date)));
alter table public.documents add constraint documents_kind_check CHECK ((kind = ANY (ARRAY['invoice'::text, 'quotation'::text])));
alter table public.documents add constraint documents_status_check CHECK ((status = ANY (ARRAY['draft'::text, 'issued'::text, 'paid'::text, 'void'::text])));
alter table public.documents add constraint documents_subtotal_check CHECK ((subtotal >= (0)::numeric));
alter table public.documents add constraint documents_tax_rate_check CHECK (((tax_rate >= (0)::numeric) AND (tax_rate <= (100)::numeric)));
alter table public.documents add constraint documents_text_lengths CHECK (((length(bill_to_name) <= 200) AND (length(bill_to_email) <= 200) AND (length(bill_to_phone) <= 40) AND (length(bill_to_address) <= 500) AND (length(notes) <= 2000) AND (length(reference) <= 40)));
alter table public.documents add constraint documents_total_check CHECK ((total >= (0)::numeric));
alter table public.home_sections add constraint home_sections_link_path_check CHECK (((link_path = ''::text) OR ((link_path ~~ '/%'::text) AND (link_path !~~ '//%'::text) AND (POSITION((chr(92)) IN (link_path)) = 0))));
alter table public.resource_assets add constraint resource_assets_asset_type_check CHECK ((asset_type = ANY (ARRAY['reference'::text, 'article'::text, 'glossary'::text, 'image'::text])));
alter table public.resource_assets add constraint resource_assets_url_check CHECK ((url ~~ 'https://%'::text));
alter table public.site_info_navigation add constraint site_info_navigation_path_check CHECK ((path = ANY (ARRAY['/knowledge-centre/'::text, '/blog/'::text, '/reference-library/'::text, '/about/'::text, '/contact/'::text])));
alter table public.site_info_navigation add constraint site_info_navigation_position_check CHECK ((("position" >= 0) AND ("position" <= 4)));
alter table public.staff_work_items add constraint staff_work_items_body_check CHECK ((char_length(body) <= 4000));
alter table public.staff_work_items add constraint staff_work_items_kind_check CHECK ((kind = ANY (ARRAY['task'::text, 'note'::text, 'ticket'::text])));
alter table public.staff_work_items add constraint staff_work_items_status_check CHECK ((status = ANY (ARRAY['todo'::text, 'doing'::text, 'done'::text, 'archived'::text])));
alter table public.staff_work_items add constraint staff_work_items_title_check CHECK (((char_length(btrim(title)) >= 1) AND (char_length(btrim(title)) <= 160)));
alter table public.checkout_upsells add constraint checkout_upsells_check CHECK (((trigger_type <> 'category'::text) OR (trigger_category_id IS NOT NULL)));
alter table public.checkout_upsells add constraint checkout_upsells_check1 CHECK (((trigger_type <> 'product'::text) OR (trigger_product_id IS NOT NULL)));
alter table public.checkout_upsells add constraint checkout_upsells_check2 CHECK (((trigger_product_id IS NULL) OR (trigger_product_id <> product_id)));
alter table public.checkout_upsells add constraint checkout_upsells_discount_percent_check CHECK (((discount_percent >= 0) AND (discount_percent <= 50)));
alter table public.checkout_upsells add constraint checkout_upsells_trigger_type_check CHECK ((trigger_type = ANY (ARRAY['always'::text, 'category'::text, 'product'::text])));
alter table public.order_items add constraint order_items_quantity_check CHECK ((quantity > 0));
alter table public.order_items add constraint order_items_unit_price_check CHECK ((unit_price >= (0)::numeric));
alter table public.payments add constraint payments_amount_check CHECK ((amount >= (0)::numeric));
alter table public.payments add constraint payments_method_check CHECK ((method = ANY (ARRAY['mpesa'::text, 'card'::text, 'bank'::text, 'cash'::text, 'paystack'::text])));
alter table public.payments add constraint payments_status_check CHECK ((status = ANY (ARRAY['pending'::text, 'paid'::text, 'failed'::text, 'refunded'::text])));
alter table public.staff_members add constraint staff_members_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;
alter table public.customers add constraint customers_auth_user_id_fkey FOREIGN KEY (auth_user_id) REFERENCES auth.users(id) ON DELETE SET NULL;
alter table public.orders add constraint orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES customers(id);
alter table public.inquiries add constraint inquiries_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id);
alter table public.document_items add constraint document_items_document_id_fkey FOREIGN KEY (document_id) REFERENCES documents(id) ON DELETE CASCADE;
alter table public.categories add constraint categories_parent_id_fkey FOREIGN KEY (parent_id) REFERENCES categories(id);
alter table public.products add constraint products_brand_id_fkey FOREIGN KEY (brand_id) REFERENCES brands(id);
alter table public.products add constraint products_category_id_fkey FOREIGN KEY (category_id) REFERENCES categories(id);
alter table public.product_relationships add constraint product_relationships_product_id_fkey FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE;
alter table public.product_relationships add constraint product_relationships_related_product_id_fkey FOREIGN KEY (related_product_id) REFERENCES products(id) ON DELETE CASCADE;
alter table public.product_variations add constraint product_variations_product_id_fkey FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE;
alter table public.content_revisions add constraint content_revisions_page_id_fkey FOREIGN KEY (page_id) REFERENCES pages(id) ON DELETE CASCADE;
alter table public.content_links add constraint content_links_source_slug_fkey FOREIGN KEY (source_slug) REFERENCES pages(slug) ON UPDATE CASCADE ON DELETE CASCADE;
alter table public.content_links add constraint content_links_target_slug_fkey FOREIGN KEY (target_slug) REFERENCES pages(slug) ON UPDATE CASCADE ON DELETE CASCADE;
alter table public.catalogue_public_reviews add constraint catalogue_public_reviews_id_fkey FOREIGN KEY (id) REFERENCES catalogue_review_queue(id) ON DELETE CASCADE;
alter table public.catalogue_public_reviews add constraint catalogue_public_reviews_product_id_fkey FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE;
alter table public.catalogue_review_queue add constraint catalogue_review_queue_product_id_fkey FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE;
alter table public.order_status_history add constraint order_status_history_order_id_fkey FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE;
alter table public.return_cases add constraint return_cases_order_id_fkey FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE RESTRICT;
alter table public.documents add constraint documents_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES customers(id);
alter table public.staff_work_items add constraint staff_work_items_owner_id_fkey FOREIGN KEY (owner_id) REFERENCES auth.users(id) ON DELETE CASCADE;
alter table public.checkout_upsells add constraint checkout_upsells_product_id_fkey FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE;
alter table public.checkout_upsells add constraint checkout_upsells_trigger_category_id_fkey FOREIGN KEY (trigger_category_id) REFERENCES categories(id) ON DELETE CASCADE;
alter table public.checkout_upsells add constraint checkout_upsells_trigger_product_id_fkey FOREIGN KEY (trigger_product_id) REFERENCES products(id) ON DELETE CASCADE;
alter table public.order_items add constraint order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE;
alter table public.order_items add constraint order_items_product_id_fkey FOREIGN KEY (product_id) REFERENCES products(id);
alter table public.payments add constraint payments_order_id_fkey FOREIGN KEY (order_id) REFERENCES orders(id);

-- 3. Indexes
CREATE INDEX catalogue_review_product_idx ON public.catalogue_review_queue USING btree (product_id);
CREATE INDEX order_items_order_idx ON public.order_items USING btree (order_id);
CREATE INDEX products_published_created_idx ON public.products USING btree (created_at DESC) WHERE published;
CREATE INDEX return_cases_order_idx ON public.return_cases USING btree (order_id);
CREATE INDEX categories_parent_idx ON public.categories USING btree (parent_id);
CREATE INDEX catalogue_public_reviews_product_idx ON public.catalogue_public_reviews USING btree (product_id);
CREATE INDEX inquiries_user_idx ON public.inquiries USING btree (user_id);
CREATE INDEX products_category_idx ON public.products USING btree (category_id);
CREATE INDEX payments_order_idx ON public.payments USING btree (order_id);
CREATE UNIQUE INDEX brands_slug_unique ON public.brands USING btree (slug) WHERE (slug IS NOT NULL);
CREATE INDEX content_links_target_idx ON public.content_links USING btree (target_slug);
CREATE UNIQUE INDEX products_sku_unique ON public.products USING btree (sku) WHERE ((sku IS NOT NULL) AND (sku <> ''::text));
CREATE INDEX product_rel_related_idx ON public.product_relationships USING btree (related_product_id);
CREATE INDEX staff_work_owner_created ON public.staff_work_items USING btree (owner_id, created_at DESC);
CREATE INDEX product_variations_product_idx ON public.product_variations USING btree (product_id);
CREATE INDEX documents_customer_idx ON public.documents USING btree (customer_id);
CREATE INDEX order_items_product_idx ON public.order_items USING btree (product_id);
CREATE INDEX products_brand_idx ON public.products USING btree (brand_id);
CREATE INDEX content_revisions_page_idx ON public.content_revisions USING btree (page_id);
CREATE INDEX document_items_document_idx ON public.document_items USING btree (document_id);
CREATE INDEX checkout_upsells_product_idx ON public.checkout_upsells USING btree (product_id);
CREATE INDEX products_family_idx ON public.products USING btree (lower(product_family)) WHERE (product_family IS NOT NULL);
CREATE INDEX orders_customer_idx ON public.orders USING btree (customer_id);
CREATE INDEX pages_scheduled_idx ON public.pages USING btree (scheduled_for) WHERE ((NOT published) AND (scheduled_for IS NOT NULL));
CREATE INDEX order_status_history_order_idx ON public.order_status_history USING btree (order_id, created_at);

-- 4. Row level security on every table
alter table public.authors enable row level security;
alter table public.brands enable row level security;
alter table public.business_contact enable row level security;
alter table public.catalogue_public_reviews enable row level security;
alter table public.catalogue_review_queue enable row level security;
alter table public.categories enable row level security;
alter table public.checkout_upsells enable row level security;
alter table public.content_links enable row level security;
alter table public.content_revisions enable row level security;
alter table public.customers enable row level security;
alter table public.document_items enable row level security;
alter table public.documents enable row level security;
alter table public.home_sections enable row level security;
alter table public.inquiries enable row level security;
alter table public.ops_tokens enable row level security;
alter table public.order_items enable row level security;
alter table public.order_status_history enable row level security;
alter table public.orders enable row level security;
alter table public.pages enable row level security;
alter table public.payments enable row level security;
alter table public.product_relationships enable row level security;
alter table public.product_variations enable row level security;
alter table public.products enable row level security;
alter table public.resource_assets enable row level security;
alter table public.return_cases enable row level security;
alter table public.seo_redirects enable row level security;
alter table public.site_info_navigation enable row level security;
alter table public.staff_members enable row level security;
alter table public.staff_work_items enable row level security;
alter table public.suppliers enable row level security;
alter table public.topical_map enable row level security;

-- 5. Functions
CREATE OR REPLACE FUNCTION public.add_seo_redirect(old_path text, new_path text)
 RETURNS void
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
begin
  if old_path is null or new_path is null or old_path = new_path then return; end if;
  delete from public.seo_redirects where source_path = new_path;
  update public.seo_redirects set destination_path = new_path where destination_path = old_path;
  insert into public.seo_redirects (source_path, destination_path, enabled)
  select old_path, new_path, true where not exists (select 1 from public.seo_redirects where source_path = old_path);
  update public.seo_redirects set destination_path = new_path, enabled = true where source_path = old_path;
end $function$
;
CREATE OR REPLACE FUNCTION public.ke_phone(p text)
 RETURNS text
 LANGUAGE sql
 IMMUTABLE
 SET search_path TO 'public'
AS $function$
  select case
    when d ~ '^254[17][0-9]{8}$' then d
    when d ~ '^0[17][0-9]{8}$' then '254' || substr(d, 2)
    when d ~ '^[17][0-9]{8}$' then '254' || d
    else null end
  from (select regexp_replace(coalesce(p,''), '[^0-9]', '', 'g') d) x
$function$
;
CREATE OR REPLACE FUNCTION public.slugify(t text)
 RETURNS text
 LANGUAGE sql
 IMMUTABLE
 SET search_path TO ''
AS $function$
  select trim(both '-' from regexp_replace(lower(coalesce(t,'')), '[^a-z0-9]+', '-', 'g'))
$function$
;
CREATE OR REPLACE FUNCTION public.strip_dashes(t text)
 RETURNS text LANGUAGE sql IMMUTABLE SET search_path TO 'public'
AS $function$
select regexp_replace(regexp_replace(regexp_replace(regexp_replace(t,
  '(\d)\s*[–—]\s*(\d)', '\1-\2', 'g'),
  '(^|\n)[ \t]*[–—][ \t]*', '\1- ', 'g'),
  '\s*[–—]\s*', ', ', 'g'),
  ',\s*,', ',', 'g')
$function$;
CREATE OR REPLACE FUNCTION public.confirm_checkout_payment(p_reference text, p_amount numeric, p_channel text, p_paid_at timestamp with time zone, p_gateway jsonb)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
declare o record; v_method text;
begin
  select * into o from orders where reference = p_reference for update;
  if o.id is null then raise exception 'Unknown order %', p_reference; end if;
  if o.payment_status = 'paid' then return jsonb_build_object('reference', o.reference, 'status', 'already_paid'); end if;
  if p_amount < o.total then
    update payments set status = 'failed', gateway_response = p_gateway where order_id = o.id and reference = p_reference;
    raise exception 'Amount paid (%) is less than the order total (%)', p_amount, o.total;
  end if;
  v_method := case p_channel when 'mobile_money' then 'mpesa' when 'card' then 'card' when 'bank' then 'bank' when 'bank_transfer' then 'bank' else 'paystack' end;
  update payments set status = 'paid', method = v_method, channel = p_channel, gateway_response = p_gateway, paid_at = coalesce(p_paid_at, now())
    where order_id = o.id and reference = p_reference;
  update orders set payment_status = 'paid', paid_at = coalesce(p_paid_at, now()), status = 'confirmed', updated_at = now() where id = o.id;
  return jsonb_build_object('reference', o.reference, 'status', 'paid');
end $function$
;
CREATE OR REPLACE FUNCTION public.create_checkout_order(p_items jsonb, p_customer jsonb, p_upsells jsonb DEFAULT '[]'::jsonb, p_channel text DEFAULT 'paystack'::text)
 RETURNS jsonb
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public'
AS $function$
declare
  v_name text := btrim(coalesce(p_customer->>'name',''));
  v_phone text := ke_phone(p_customer->>'phone');
  v_email text := nullif(lower(btrim(coalesce(p_customer->>'email',''))),'');
  v_method text := coalesce(nullif(p_customer->>'delivery_method',''),'delivery');
  v_area text := left(btrim(coalesce(p_customer->>'area','')),120);
  v_address text := left(btrim(coalesce(p_customer->>'address','')),300);
  v_notes text := left(btrim(coalesce(p_customer->>'notes','')),500);
  v_ref text; v_order uuid; v_customer uuid;
  v_sub numeric := 0; v_disc numeric := 0; v_lines jsonb := '[]'::jsonb;
  it jsonb; up jsonb; pr record; u record; q int; unit numeric; cart_ids uuid[] := '{}'; cart_cats uuid[] := '{}';
begin
  if length(v_name) < 2 or length(v_name) > 80 then raise exception 'Please enter your full name'; end if;
  if v_phone is null then raise exception 'Please enter a valid Kenyan phone number'; end if;
  if v_email is not null and v_email !~ '^[^@\s]+@[^@\s]+\.[a-z]{2,}$' then raise exception 'Please check your email address'; end if;
  if p_channel not in ('paystack','whatsapp') then raise exception 'Unknown checkout channel'; end if;
  if v_method not in ('delivery','pickup') then raise exception 'Choose delivery or pickup'; end if;
  if v_method = 'delivery' and length(v_area) < 2 then raise exception 'Please enter your town or area for delivery'; end if;
  if jsonb_typeof(p_items) <> 'array' or jsonb_array_length(p_items) = 0 or jsonb_array_length(p_items) > 30 then raise exception 'Your cart is empty'; end if;
  if (select count(*) from orders where phone = v_phone and payment_status = 'unpaid' and created_at > now() - interval '1 hour') >= 15 then
    raise exception 'Too many unpaid orders. Please call or WhatsApp us on +254 728 901605';
  end if;

  v_ref := 'WSK-' || to_char(now() at time zone 'Africa/Nairobi','YYMMDD') || '-' || upper(substr(md5(gen_random_uuid()::text),1,6));
  select id into v_customer from customers where phone = v_phone and auth_user_id is null order by created_at desc limit 1;
  if v_customer is null then insert into customers(name,email,phone) values (v_name,v_email,v_phone) returning id into v_customer;
  else update customers set name = v_name, email = coalesce(v_email, email) where id = v_customer; end if;
  insert into orders(customer_id, reference, status, total, customer_name, phone, email, delivery_method, delivery_area, delivery_address, notes, source)
    values (v_customer, v_ref, 'pending', 0, v_name, v_phone, v_email, v_method, v_area, v_address, v_notes, case when p_channel = 'whatsapp' then 'whatsapp-checkout' else 'website-checkout' end) returning id into v_order;

  for it in select * from jsonb_array_elements(p_items) loop
    q := least(greatest(coalesce((it->>'qty')::int,1),1),99);
    select p.id, p.name, p.slug, p.price, p.sale_price, p.category_id into pr from products p
      where p.slug = it->>'slug' and p.published and not p.is_demo;
    if pr.id is null then raise exception 'A product in your cart is no longer available. Please refresh the page'; end if;
    if pr.id = any(cart_ids) then continue; end if;
    unit := case when coalesce(pr.sale_price,0) > 0 and pr.sale_price < pr.price then pr.sale_price else pr.price end;
    if coalesce(unit,0) <= 0 then raise exception '% has no online price. Please call or WhatsApp us to order it', pr.name; end if;
    insert into order_items(order_id, product_id, quantity, unit_price, product_name, product_slug, list_price)
      values (v_order, pr.id, q, unit, pr.name, pr.slug, pr.price);
    v_sub := v_sub + unit * q; cart_ids := cart_ids || pr.id; cart_cats := cart_cats || pr.category_id;
    v_lines := v_lines || jsonb_build_object('name', pr.name, 'qty', q, 'unit', unit);
  end loop;

  for up in select * from jsonb_array_elements(coalesce(p_upsells,'[]'::jsonb)) loop
    select cu.id, cu.discount_percent, p.id pid, p.name, p.slug, p.price, p.sale_price into u
      from checkout_upsells cu join products p on p.id = cu.product_id
      where cu.id::text = (up#>>'{}') and cu.active and p.published and not p.is_demo
        and (cu.trigger_type = 'always' or (cu.trigger_type = 'category' and cu.trigger_category_id = any(cart_cats))
             or (cu.trigger_type = 'product' and cu.trigger_product_id = any(cart_ids)));
    if u.id is null or u.pid = any(cart_ids) then continue; end if;
    unit := case when coalesce(u.sale_price,0) > 0 and u.sale_price < u.price then u.sale_price else u.price end;
    if coalesce(unit,0) <= 0 then continue; end if;
    v_disc := v_disc + round(unit * u.discount_percent / 100.0);
    unit := unit - round(unit * u.discount_percent / 100.0);
    insert into order_items(order_id, product_id, quantity, unit_price, product_name, product_slug, list_price, is_upsell, upsell_id)
      values (v_order, u.pid, 1, unit, u.name, u.slug, u.price, true, u.id);
    v_sub := v_sub + unit; cart_ids := cart_ids || u.pid;
    v_lines := v_lines || jsonb_build_object('name', u.name, 'qty', 1, 'unit', unit, 'upsell', true);
  end loop;

  update orders set subtotal = v_sub, discount_total = v_disc, total = v_sub where id = v_order;
  if p_channel = 'paystack' then
    insert into payments(order_id, reference, method, status, amount, gateway) values (v_order, v_ref, 'paystack', 'pending', v_sub, 'paystack');
  end if;
  return jsonb_build_object('reference', v_ref, 'amount', v_sub, 'email', v_email, 'phone', v_phone, 'name', v_name, 'lines', v_lines,
    'delivery_method', v_method, 'area', v_area, 'address', v_address, 'notes', v_notes, 'channel', p_channel);
end $function$
;
CREATE OR REPLACE FUNCTION public.shop_category_cycle_guard()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$
begin
 perform pg_catalog.pg_advisory_xact_lock(172982311);
 if new.parent_id is not null and exists (
 with recursive ancestors(id,parent_id) as (
 select c.id,c.parent_id from public.categories c where c.id=new.parent_id
 union select c.id,c.parent_id from public.categories c join ancestors a on c.id=a.parent_id
 ) select 1 from ancestors where id=new.id
 ) then raise exception 'Category cannot be its own ancestor'; end if;
 return new;
end $function$
;
CREATE OR REPLACE FUNCTION public.shop_fill_sku()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$
begin
 if coalesce(new.sku,'')='' or new.sku ~ '[[:space:][:cntrl:]\u00A0\u1680\u2000-\u200A\u2028\u2029\u202F\u205F\u3000\uFEFF\uFFFE\uFFFF]' then
   if tg_op='UPDATE' and coalesce(old.sku,'')<>'' and old.sku !~ '[^!-~]' then
     new.sku:=old.sku;
   else
     new.sku:=case when tg_table_name='product_variations' then 'WSK-V-' else 'WSK-P-' end || upper(replace(new.id::text,'-',''));
   end if;
 end if;
 return new;
end $function$
;
CREATE OR REPLACE FUNCTION public.shop_inquiry_limit()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$ begin
 if (select auth.uid()) is null or new.user_id<>(select auth.uid()) then raise exception 'Sign-in required'; end if;
 perform pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtextextended(new.user_id::text,0));
 if (select count(*) from public.inquiries where user_id=new.user_id and created_at>now()-interval '1 hour')>=5 then raise exception 'Enquiry limit reached. Try again later.';end if;
 new.created_at=now();new.reply_email=coalesce((select auth.jwt())->>'email','');
 if new.reply_email='' then raise exception 'Email sign-in required';end if;
 return new;end $function$
;
CREATE OR REPLACE FUNCTION public.shop_normalize_page_text()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$
begin
 new.summary:=coalesce(new.summary,'');
 new.parent_slug:=coalesce(new.parent_slug,'');
 new.topic_cluster:=coalesce(new.topic_cluster,'');
 new.cover_image:=coalesce(new.cover_image,'');
 new.author_name:=coalesce(new.author_name,'');
 new.meta_title:=coalesce(new.meta_title,'');
 new.meta_description:=coalesce(new.meta_description,'');
 return new;
end;
$function$
;
CREATE OR REPLACE FUNCTION public.shop_order_status_history()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$ begin
 if old.status is distinct from new.status then
 insert into public.order_status_history(order_id,previous_status,new_status) values(new.id,old.status,new.status);
 end if; return new;
end $function$
;
CREATE OR REPLACE FUNCTION public.shop_page_revision()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$ begin
 insert into public.content_revisions(page_id,snapshot) values(old.id,to_jsonb(old));
 new.modified_at=now();
 if new.published and not old.published then new.published_at=now(); end if;
 return new;
end $function$
;
CREATE OR REPLACE FUNCTION public.shop_sync_review_public_copy()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$
begin
 if new.status='approved' and new.consent_confirmed and length(trim(new.source_note))>0 then
  insert into public.catalogue_public_reviews(id,product_id,rating,review_text,created_at) values(new.id,new.product_id,new.rating,new.review_text,new.created_at)
  on conflict(id) do update set product_id=excluded.product_id,rating=excluded.rating,review_text=excluded.review_text;
 else
  delete from public.catalogue_public_reviews where id=new.id;
 end if;
 return new;
end $function$
;
CREATE OR REPLACE FUNCTION public.no_dashes_trg()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public'
AS $function$
begin
  if to_jsonb(new)::text ~ '[–—]' then new := jsonb_populate_record(new, strip_dashes(to_jsonb(new)::text)::jsonb); end if;
  return new;
end $function$
;
CREATE OR REPLACE FUNCTION public.notify_order_email()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'public', 'extensions'
AS $function$
declare tok text;
begin
  -- Paid on the website, or a WhatsApp checkout order once its items and total are saved.
  if (new.payment_status = 'paid' and old.payment_status is distinct from 'paid')
     or (new.source = 'whatsapp-checkout' and coalesce(old.total,0) = 0 and new.total > 0) then
    select token into tok from ops_tokens where name = 'order-notify';
    if tok is not null then
      perform net.http_post(
        url := 'https://ufubyejxybgjfoifqqfz.supabase.co/functions/v1/order-notify',
        body := jsonb_build_object('reference', new.reference),
        headers := jsonb_build_object('Content-Type','application/json','x-notify-token', tok),
        timeout_milliseconds := 15000);
    end if;
  end if;
  return new;
exception when others then
  raise warning 'order email not queued for %: %', new.reference, sqlerrm;
  return new;
end $function$
;
CREATE OR REPLACE FUNCTION public.product_seo_defaults()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public'
AS $function$
declare base text; candidate text; n int := 1;
begin
  if coalesce(trim(new.slug),'') = '' then
    base := left(public.slugify(new.name), 90); candidate := base;
    while exists (select 1 from public.products p where p.slug = candidate and p.id is distinct from new.id) loop
      n := n + 1; candidate := base || '-' || n;
    end loop;
    new.slug := candidate;
  end if;
  if coalesce(trim(new.sku),'') = '' then
    base := 'WSK-' || upper(left(new.slug, 40)); candidate := base; n := 1;
    while exists (select 1 from public.products p where p.sku = candidate and p.id is distinct from new.id) loop
      n := n + 1; candidate := base || '-' || n;
    end loop;
    new.sku := candidate;
  end if;
  -- Image alt text: always present, taken from the product name. If it was the old name, it follows a rename;
  -- alt text written by staff is kept.
  if coalesce(trim(new.image_alt),'') = '' or lower(trim(new.image_alt)) in ('image','photo','picture','img','product','product image') then
    new.image_alt := left(trim(new.name), 125);
  elsif tg_op = 'UPDATE' and new.name is distinct from old.name and trim(coalesce(old.image_alt,'')) = left(trim(coalesce(old.name,'')),125) and new.image_alt is not distinct from old.image_alt then
    new.image_alt := left(trim(new.name), 125);
  end if;
  return new;
end $function$
;
CREATE OR REPLACE FUNCTION public.redirect_on_slug_change()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO ''
AS $function$
declare prefix text;
begin
  if new.slug is not distinct from old.slug then return new; end if;
  prefix := case tg_table_name when 'products' then '/product/' when 'categories' then '/product-category/' when 'brands' then '/brands/' end;
  if tg_table_name = 'pages' then
    prefix := case when new.content_type in ('blog','article') then '/blog/' else '/' end;
  end if;
  perform public.add_seo_redirect(prefix || old.slug || '/', prefix || new.slug || '/');
  return new;
end $function$
;
CREATE OR REPLACE FUNCTION public.rls_auto_enable()
 RETURNS event_trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
 SET search_path TO 'pg_catalog'
AS $function$
DECLARE
  cmd record;
  tbl name;
BEGIN
  FOR cmd IN
    SELECT *
    FROM pg_event_trigger_ddl_commands()
    WHERE command_tag IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
      AND object_type IN ('table','partitioned table')
  LOOP
     IF cmd.schema_name IS NOT NULL AND cmd.schema_name IN ('public') AND cmd.schema_name NOT IN ('pg_catalog','information_schema') AND cmd.schema_name NOT LIKE 'pg_toast%' AND cmd.schema_name NOT LIKE 'pg_temp%' THEN
      BEGIN
        SELECT c.relname INTO tbl FROM pg_catalog.pg_class c WHERE c.oid = cmd.objid;
        EXECUTE format('alter table if exists %I.%I enable row level security', cmd.schema_name, tbl);
        RAISE LOG 'rls_auto_enable: enabled RLS on %', cmd.object_identity;
      EXCEPTION
        WHEN OTHERS THEN
          RAISE LOG 'rls_auto_enable: failed to enable RLS on %', cmd.object_identity;
      END;
     ELSE
        RAISE LOG 'rls_auto_enable: skip % (either system schema or not in enforced list: %.)', cmd.object_identity, cmd.schema_name;
     END IF;
  END LOOP;
END;
$function$
;
CREATE OR REPLACE FUNCTION public.sync_meta_price()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO 'public'
AS $function$
declare v numeric := case when coalesce(new.sale_price,0)>0 and new.sale_price<new.price then new.sale_price else new.price end;
begin
  if v > 0 and new.meta_description ~ 'KSh [0-9,]+' and (new.price is distinct from old.price or new.sale_price is distinct from old.sale_price) then
    new.meta_description := regexp_replace(new.meta_description, 'KSh [0-9,]+', 'KSh ' || to_char(round(v), 'FM999,999,999'));
  end if;
  return new;
end $function$
;
CREATE OR REPLACE FUNCTION public.taxonomy_slug_default()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$
begin
  if coalesce(trim(new.slug),'') = '' then new.slug := public.slugify(new.name); end if;
  return new;
end $function$
;
CREATE OR REPLACE FUNCTION public.touch_modified_at()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$
begin new.modified_at := now(); return new; end $function$
;
CREATE OR REPLACE FUNCTION public.touch_updated_at()
 RETURNS trigger
 LANGUAGE plpgsql
 SET search_path TO ''
AS $function$
begin new.updated_at := now(); return new; end $function$
;

-- 6. Views
create view public.monthly_paid_payments with (security_invoker=true) as SELECT (date_trunc('month'::text, (created_at AT TIME ZONE 'Africa/Nairobi'::text)))::date AS month,
    sum(amount) AS total,
    count(*) AS payment_count
   FROM payments
  WHERE (status = 'paid'::text)
  GROUP BY ((date_trunc('month'::text, (created_at AT TIME ZONE 'Africa/Nairobi'::text)))::date);

-- 7. Triggers
CREATE TRIGGER shop_page_revision BEFORE UPDATE ON public.pages FOR EACH ROW EXECUTE FUNCTION shop_page_revision();
CREATE TRIGGER shop_inquiry_limit BEFORE INSERT ON public.inquiries FOR EACH ROW EXECUTE FUNCTION shop_inquiry_limit();
CREATE TRIGGER shop_category_cycle_guard BEFORE INSERT OR UPDATE OF parent_id ON public.categories FOR EACH ROW EXECUTE FUNCTION shop_category_cycle_guard();
CREATE TRIGGER shop_sync_review_public_copy AFTER INSERT OR UPDATE ON public.catalogue_review_queue FOR EACH ROW EXECUTE FUNCTION shop_sync_review_public_copy();
CREATE TRIGGER shop_order_status_history AFTER UPDATE OF status ON public.orders FOR EACH ROW EXECUTE FUNCTION shop_order_status_history();
CREATE TRIGGER products_touch BEFORE UPDATE ON public.products FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER categories_touch BEFORE UPDATE ON public.categories FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER brands_touch BEFORE UPDATE ON public.brands FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER pages_touch BEFORE UPDATE ON public.pages FOR EACH ROW EXECUTE FUNCTION touch_modified_at();
CREATE TRIGGER products_slug_redirect AFTER UPDATE OF slug ON public.products FOR EACH ROW EXECUTE FUNCTION redirect_on_slug_change();
CREATE TRIGGER categories_slug_redirect AFTER UPDATE OF slug ON public.categories FOR EACH ROW EXECUTE FUNCTION redirect_on_slug_change();
CREATE TRIGGER brands_slug_redirect AFTER UPDATE OF slug ON public.brands FOR EACH ROW EXECUTE FUNCTION redirect_on_slug_change();
CREATE TRIGGER pages_slug_redirect AFTER UPDATE OF slug ON public.pages FOR EACH ROW EXECUTE FUNCTION redirect_on_slug_change();
CREATE TRIGGER products_seo_defaults BEFORE INSERT OR UPDATE ON public.products FOR EACH ROW EXECUTE FUNCTION product_seo_defaults();
CREATE TRIGGER categories_slug_default BEFORE INSERT OR UPDATE ON public.categories FOR EACH ROW EXECUTE FUNCTION taxonomy_slug_default();
CREATE TRIGGER brands_slug_default BEFORE INSERT OR UPDATE ON public.brands FOR EACH ROW EXECUTE FUNCTION taxonomy_slug_default();
CREATE TRIGGER products_sync_meta_price BEFORE UPDATE OF price, sale_price ON public.products FOR EACH ROW EXECUTE FUNCTION sync_meta_price();
CREATE TRIGGER zz_no_dashes BEFORE INSERT OR UPDATE ON public.products FOR EACH ROW EXECUTE FUNCTION no_dashes_trg();
CREATE TRIGGER zz_no_dashes BEFORE INSERT OR UPDATE ON public.categories FOR EACH ROW EXECUTE FUNCTION no_dashes_trg();
CREATE TRIGGER zz_no_dashes BEFORE INSERT OR UPDATE ON public.brands FOR EACH ROW EXECUTE FUNCTION no_dashes_trg();
CREATE TRIGGER zz_no_dashes BEFORE INSERT OR UPDATE ON public.pages FOR EACH ROW EXECUTE FUNCTION no_dashes_trg();
CREATE TRIGGER zz_no_dashes BEFORE INSERT OR UPDATE ON public.home_sections FOR EACH ROW EXECUTE FUNCTION no_dashes_trg();
CREATE TRIGGER zz_no_dashes BEFORE INSERT OR UPDATE ON public.site_info_navigation FOR EACH ROW EXECUTE FUNCTION no_dashes_trg();
CREATE TRIGGER zz_no_dashes BEFORE INSERT OR UPDATE ON public.product_variations FOR EACH ROW EXECUTE FUNCTION no_dashes_trg();
CREATE TRIGGER shop_normalize_page_text BEFORE INSERT OR UPDATE ON public.pages FOR EACH ROW EXECUTE FUNCTION shop_normalize_page_text();
CREATE TRIGGER orders_notify_email AFTER UPDATE OF payment_status, total ON public.orders FOR EACH ROW EXECUTE FUNCTION notify_order_email();
CREATE TRIGGER shop_fill_sku BEFORE INSERT OR UPDATE ON public.products FOR EACH ROW EXECUTE FUNCTION shop_fill_sku();
CREATE TRIGGER shop_fill_sku BEFORE INSERT OR UPDATE ON public.product_variations FOR EACH ROW EXECUTE FUNCTION shop_fill_sku();

-- 8. Storage bucket for photos (public read by URL, staff only can write)
insert into storage.buckets(id,name,public,file_size_limit) values('product-images','product-images',true,5242880) on conflict(id) do nothing;

-- 9. Policies
create policy staff_read_own on public.staff_members for select to authenticated using ((user_id = ( SELECT auth.uid() AS uid)));
create policy staff_manage on public.categories for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.brands for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.products for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.customers for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.orders for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.order_items for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.payments for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.suppliers for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.inquiries for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.documents for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.pages for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy public_categories on public.categories for select to anon, authenticated using (true);
create policy public_brands on public.brands for select to anon, authenticated using (true);
create policy published_products on public.products for select to anon, authenticated using (published);
create policy published_pages on public.pages for select to anon, authenticated using (published);
create policy own_inquiries on public.inquiries for select to authenticated using ((user_id = ( SELECT auth.uid() AS uid)));
create policy submit_inquiry on public.inquiries for insert to authenticated with check (((user_id = ( SELECT auth.uid() AS uid)) AND (status = 'new'::text)));
create policy shop_image_read on storage.objects for select to authenticated using (((bucket_id = 'product-images'::text) AND (EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))));
create policy shop_image_insert on storage.objects for insert to authenticated with check (((bucket_id = 'product-images'::text) AND (EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))));
create policy shop_image_update on storage.objects for update to authenticated using (((bucket_id = 'product-images'::text) AND (EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))))) with check (((bucket_id = 'product-images'::text) AND (EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))));
create policy shop_image_delete on storage.objects for delete to authenticated using (((bucket_id = 'product-images'::text) AND (EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))));
create policy staff_manage on public.document_items for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.seo_redirects for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.topical_map for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.product_relationships for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.product_variations for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy visible_relationships on public.product_relationships for select to anon, authenticated using (((EXISTS ( SELECT 1
   FROM products p
  WHERE ((p.id = product_relationships.product_id) AND p.published))) AND (EXISTS ( SELECT 1
   FROM products p
  WHERE ((p.id = product_relationships.related_product_id) AND p.published)))));
create policy visible_variations on public.product_variations for select to anon, authenticated using ((published AND (EXISTS ( SELECT 1
   FROM products p
  WHERE ((p.id = product_variations.product_id) AND p.published)))));
create policy staff_manage on public.authors for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.content_links for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.content_revisions for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy public_authors on public.authors for select to anon, authenticated using (published);
create policy public_content_links on public.content_links for select to anon, authenticated using (((EXISTS ( SELECT 1
   FROM pages p
  WHERE ((p.slug = content_links.source_slug) AND p.published))) AND (EXISTS ( SELECT 1
   FROM pages p
  WHERE ((p.slug = content_links.target_slug) AND p.published)))));
create policy public_contact on public.business_contact for select to anon, authenticated using (published);
create policy staff_manage on public.business_contact for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.catalogue_review_queue for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.catalogue_public_reviews for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy public_reviews_read on public.catalogue_public_reviews for select to anon, authenticated using ((EXISTS ( SELECT 1
   FROM products p
  WHERE ((p.id = catalogue_public_reviews.product_id) AND p.published AND (NOT p.is_demo)))));
create policy staff_manage on public.resource_assets for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy own_customer_record on public.customers for select to authenticated using ((auth_user_id = ( SELECT auth.uid() AS uid)));
create policy own_order_record on public.orders for select to authenticated using ((EXISTS ( SELECT 1
   FROM customers c
  WHERE ((c.id = orders.customer_id) AND (c.auth_user_id = ( SELECT auth.uid() AS uid))))));
create policy staff_manage on public.order_status_history for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_manage on public.return_cases for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy own_status_history on public.order_status_history for select to authenticated using ((EXISTS ( SELECT 1
   FROM (orders o
     JOIN customers c ON ((c.id = o.customer_id)))
  WHERE ((o.id = order_status_history.order_id) AND (c.auth_user_id = ( SELECT auth.uid() AS uid))))));
create policy staff_manage on public.home_sections for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy public_read on public.home_sections for select to anon, authenticated using (published);
create policy public_read on public.resource_assets for select to anon, authenticated using (published);
create policy navigation_read on public.site_info_navigation for select to anon, authenticated using (true);
create policy navigation_insert on public.site_info_navigation for insert to authenticated with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy navigation_update on public.site_info_navigation for update to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy staff_work_own_select on public.staff_work_items for select to authenticated using (((owner_id = ( SELECT auth.uid() AS uid)) AND (EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))));
create policy staff_work_own_insert on public.staff_work_items for insert to authenticated with check (((owner_id = ( SELECT auth.uid() AS uid)) AND (EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))));
create policy staff_work_own_update on public.staff_work_items for update to authenticated using (((owner_id = ( SELECT auth.uid() AS uid)) AND (EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))))) with check (((owner_id = ( SELECT auth.uid() AS uid)) AND (EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))));
create policy public_redirects on public.seo_redirects for select to anon, authenticated using (enabled);
create policy staff_manage on public.checkout_upsells for all to authenticated using ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid))))) with check ((EXISTS ( SELECT 1
   FROM staff_members s
  WHERE (s.user_id = ( SELECT auth.uid() AS uid)))));
create policy visible_upsells on public.checkout_upsells for select to anon, authenticated using ((active AND (EXISTS ( SELECT 1
   FROM products p
  WHERE ((p.id = checkout_upsells.product_id) AND p.published AND (NOT p.is_demo))))));

-- 10. Grants: start from nothing, then give only what is needed
revoke all on all tables in schema public from anon, authenticated;
grant delete, insert, references, select, trigger, truncate, update on public.authors to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.brands to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.business_contact to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.catalogue_public_reviews to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.catalogue_review_queue to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.categories to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.checkout_upsells to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.content_links to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.content_revisions to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.customers to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.document_items to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.documents to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.home_sections to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.inquiries to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.monthly_paid_payments to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.ops_tokens to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.order_items to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.order_status_history to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.orders to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.pages to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.payments to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.product_relationships to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.product_variations to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.products to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.resource_assets to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.return_cases to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.seo_redirects to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.site_info_navigation to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.staff_members to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.staff_work_items to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.suppliers to service_role;
grant delete, insert, references, select, trigger, truncate, update on public.topical_map to service_role;
grant delete, insert, select, update on public.authors to authenticated;
grant delete, insert, select, update on public.brands to authenticated;
grant delete, insert, select, update on public.business_contact to authenticated;
grant delete, insert, select, update on public.catalogue_public_reviews to authenticated;
grant delete, insert, select, update on public.catalogue_review_queue to authenticated;
grant delete, insert, select, update on public.categories to authenticated;
grant delete, insert, select, update on public.checkout_upsells to authenticated;
grant delete, insert, select, update on public.content_links to authenticated;
grant delete, insert, select, update on public.content_revisions to authenticated;
grant delete, insert, select, update on public.customers to authenticated;
grant delete, insert, select, update on public.document_items to authenticated;
grant delete, insert, select, update on public.documents to authenticated;
grant delete, insert, select, update on public.home_sections to authenticated;
grant delete, insert, select, update on public.inquiries to authenticated;
grant delete, insert, select, update on public.order_items to authenticated;
grant delete, insert, select, update on public.order_status_history to authenticated;
grant delete, insert, select, update on public.orders to authenticated;
grant delete, insert, select, update on public.pages to authenticated;
grant delete, insert, select, update on public.payments to authenticated;
grant delete, insert, select, update on public.product_relationships to authenticated;
grant delete, insert, select, update on public.product_variations to authenticated;
grant delete, insert, select, update on public.products to authenticated;
grant delete, insert, select, update on public.resource_assets to authenticated;
grant delete, insert, select, update on public.return_cases to authenticated;
grant delete, insert, select, update on public.seo_redirects to authenticated;
grant delete, insert, select, update on public.suppliers to authenticated;
grant delete, insert, select, update on public.topical_map to authenticated;
grant insert, select, update on public.site_info_navigation to authenticated;
grant insert, select, update on public.staff_work_items to authenticated;
grant select on public.authors to anon;
grant select on public.brands to anon;
grant select on public.business_contact to anon;
grant select on public.catalogue_public_reviews to anon;
grant select on public.categories to anon;
grant select on public.checkout_upsells to anon;
grant select on public.content_links to anon;
grant select on public.home_sections to anon;
grant select on public.monthly_paid_payments to authenticated;
grant select on public.pages to anon;
grant select on public.product_relationships to anon;
grant select on public.product_variations to anon;
grant select on public.products to anon;
grant select on public.resource_assets to anon;
grant select on public.site_info_navigation to anon;
grant select on public.staff_members to authenticated;
revoke all on all functions in schema public from public, anon, authenticated;
grant execute on function public.add_seo_redirect(old_path text, new_path text) to service_role;
grant execute on function public.ke_phone(p text) to anon;
grant execute on function public.ke_phone(p text) to authenticated;
grant execute on function public.ke_phone(p text) to service_role;
grant execute on function public.slugify(t text) to anon;
grant execute on function public.slugify(t text) to authenticated;
grant execute on function public.slugify(t text) to service_role;
grant execute on function public.strip_dashes(t text) to anon;
grant execute on function public.strip_dashes(t text) to authenticated;
grant execute on function public.strip_dashes(t text) to service_role;
grant execute on function public.confirm_checkout_payment(p_reference text, p_amount numeric, p_channel text, p_paid_at timestamp with time zone, p_gateway jsonb) to service_role;
grant execute on function public.create_checkout_order(p_items jsonb, p_customer jsonb, p_upsells jsonb, p_channel text) to anon;
grant execute on function public.create_checkout_order(p_items jsonb, p_customer jsonb, p_upsells jsonb, p_channel text) to authenticated;
grant execute on function public.create_checkout_order(p_items jsonb, p_customer jsonb, p_upsells jsonb, p_channel text) to service_role;
grant execute on function public.shop_category_cycle_guard() to service_role;
grant execute on function public.shop_fill_sku() to service_role;
grant execute on function public.shop_inquiry_limit() to service_role;
grant execute on function public.shop_normalize_page_text() to service_role;
grant execute on function public.shop_order_status_history() to service_role;
grant execute on function public.shop_page_revision() to service_role;
grant execute on function public.shop_sync_review_public_copy() to service_role;
grant execute on function public.no_dashes_trg() to anon;
grant execute on function public.no_dashes_trg() to authenticated;
grant execute on function public.no_dashes_trg() to service_role;
grant execute on function public.notify_order_email() to service_role;
grant execute on function public.product_seo_defaults() to anon;
grant execute on function public.product_seo_defaults() to authenticated;
grant execute on function public.product_seo_defaults() to service_role;
grant execute on function public.redirect_on_slug_change() to service_role;
grant execute on function public.rls_auto_enable() to service_role;
grant execute on function public.sync_meta_price() to anon;
grant execute on function public.sync_meta_price() to authenticated;
grant execute on function public.sync_meta_price() to service_role;
grant execute on function public.taxonomy_slug_default() to anon;
grant execute on function public.taxonomy_slug_default() to authenticated;
grant execute on function public.taxonomy_slug_default() to service_role;
grant execute on function public.touch_modified_at() to anon;
grant execute on function public.touch_modified_at() to authenticated;
grant execute on function public.touch_modified_at() to service_role;
grant execute on function public.touch_updated_at() to anon;
grant execute on function public.touch_updated_at() to authenticated;
grant execute on function public.touch_updated_at() to service_role;

-- 11. New tables get RLS automatically
create event trigger ensure_rls on ddl_command_end when tag in ('CREATE TABLE','CREATE TABLE AS','SELECT INTO') execute function public.rls_auto_enable();

-- 12. Private token shared by the database trigger and the order email function
insert into public.ops_tokens(name,token) values('order-notify', replace(gen_random_uuid()::text||gen_random_uuid()::text,'-',''));
commit;
