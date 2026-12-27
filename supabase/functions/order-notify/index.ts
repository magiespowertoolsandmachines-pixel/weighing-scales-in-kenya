// Order emails. Called by the database (pg_net) when an order is paid on the website or saved through
// "Checkout via WhatsApp". Sends an alert to the shop and, when the customer gave an email, a receipt to them.
// Auth: x-notify-token must equal ops_tokens(name='order-notify'), read with the service key.
// Secrets: RESEND_API_KEY (sending key for weighingscaleskenya.co.ke); optional ORDER_NOTIFY_TO.
import {customerEmail, shopEmail} from './emails.js';
const url = Deno.env.get('SUPABASE_URL')!, key = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
const RESEND = Deno.env.get('RESEND_API_KEY') || '';
const SHOP_TO = (Deno.env.get('ORDER_NOTIFY_TO') || 'notifications@weighingscaleskenya.co.ke').split(',').map(s => s.trim()).filter(Boolean);
const FROM = 'Weighing Scales Kenya <notifications@weighingscaleskenya.co.ke>';
const h = {apikey: key, Authorization: 'Bearer ' + key, 'Content-Type': 'application/json'};
async function rest(path: string) {
  const r = await fetch(url + '/rest/v1/' + path, {headers: h});
  if (!r.ok) throw new Error(path.split('?')[0] + ' ' + r.status + ' ' + (await r.text()).slice(0, 200));
  const t = await r.text(); return t ? JSON.parse(t) : null;
}
const realEmail = (e: string | null) => !!e && /^[^@\s]+@[^@\s]+\.[a-z]{2,}$/i.test(e) && !/@customers\.weighingscaleskenya\.co\.ke$/i.test(e);
async function send(payload: Record<string, unknown>, idem: string) {
  const r = await fetch('https://api.resend.com/emails', {method: 'POST', headers: {Authorization: 'Bearer ' + RESEND, 'Content-Type': 'application/json', 'Idempotency-Key': idem}, body: JSON.stringify(payload)});
  if (!r.ok) throw new Error('resend ' + r.status + ' ' + (await r.text()).slice(0, 300));
  return r.json();
}
// Quote, contact, warranty and return requests from the website forms: alert the shop, and confirm to the customer.
const e = (v: unknown) => String(v ?? '').replace(/[&<>"']/g, c => ({'&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;'}[c]!));
async function webRequest(ref: string) {
  if (!/^(QTE|REQ)-\d{6}-[A-F0-9]{5}$/.test(ref)) return Response.json({error: 'bad reference'}, {status: 400});
  const [w] = await rest('web_requests?select=*&reference=eq.' + ref + '&limit=1') as any[];
  if (!w) return Response.json({error: 'unknown request'}, {status: 404});
  const kind = String(w.kind).replaceAll('_', ' ');
  const items = (Array.isArray(w.items) ? w.items : []) as {name: string; qty: number}[];
  const rows = ([['Name', w.name], ['Phone', '+' + w.phone], ['Email', w.email], ['Company', w.company], ['KRA PIN', w.kra_pin], ['County', w.county], ['Delivery point', w.location], ['Order number', w.order_reference], ['Message', w.message]] as [string, string][]).filter(r => r[1]);
  const list = items.length ? '<p style="margin:16px 0 4px"><strong>Scales</strong></p><ul style="margin:0;padding-left:20px">' + items.map(i => `<li>${e(i.name)} x ${e(i.qty)}</li>`).join('') + '</ul>' : '';
  const wrap = (title: string, body: string) => `<div style="font-family:Urbanist,Arial,sans-serif;font-size:16px;line-height:1.55;color:#172b35;max-width:600px;margin:auto;padding:24px"><img src="https://www.weighingscaleskenya.co.ke/brand/logo.png" width="184" height="50" alt="Weighing Scales Kenya"><h1 style="font-size:24px;line-height:1.2">${title}</h1>${body}</div>`;
  const text = rows.map(r => r.join(': ')).join('\n') + (items.length ? '\n\nScales:\n' + items.map(i => `${i.name} x ${i.qty}`).join('\n') : '');
  const mail = realEmail(w.email);
  await send({from: FROM, to: SHOP_TO, subject: `New ${kind} request ${w.reference} from ${String(w.name).replace(/[\r\n]/g, ' ')}`, ...(mail ? {reply_to: w.email} : {}), text,
    html: wrap(`New ${e(kind)} request`, `<p>${e(w.reference)}</p><table cellpadding="0" cellspacing="0">${rows.map(([k, v]) => `<tr><td style="padding:5px 18px 5px 0;color:#55686f;vertical-align:top">${k}</td><td style="padding:5px 0"><strong>${e(v).replace(/\n/g, '<br>')}</strong></td></tr>`).join('')}</table>${list}<p style="margin-top:22px"><a href="https://wa.me/${e(w.phone)}" style="background:#0b7a43;color:#fff;padding:12px 20px;border-radius:9px;text-decoration:none;font-weight:bold">Reply on WhatsApp</a></p>`)}, `request-${w.reference}-shop`);
  if (mail) await send({from: FROM, to: [w.email], reply_to: SHOP_TO[0], subject: `We have your request ${w.reference}`, text: `We have your request ${w.reference}. We reply Monday to Saturday, 8am to 5pm. Call or WhatsApp +254 728 901605.`,
    html: wrap('We have your request', `<p>Your number is <strong>${e(w.reference)}</strong>. We reply Monday to Saturday, 8am to 5pm.</p>${list}<p>Need us sooner? Call or WhatsApp <a href="https://wa.me/254728901605">+254 728 901605</a>.</p>`)}, `request-${w.reference}-customer`);
  return Response.json({reference: w.reference, sent: mail ? ['shop', 'customer'] : ['shop']});
}
Deno.serve(async req => {
  if (req.method !== 'POST') return new Response('method not allowed', {status: 405});
  const tok = await rest('ops_tokens?select=token&name=eq.order-notify&limit=1') as {token: string}[];
  if (!tok[0]?.token || req.headers.get('x-notify-token') !== tok[0].token) return new Response('forbidden', {status: 403});
  if (!RESEND) return Response.json({error: 'RESEND_API_KEY is not set'}, {status: 500});
  const {reference, resend, request} = await req.json().catch(() => ({}));
  if (request) return webRequest(String(request));
  if (!/^WSK-\d{6}-[A-F0-9]{6}$/.test(String(reference || ''))) return Response.json({error: 'bad reference'}, {status: 400});
  const [o] = await rest('orders?select=*&reference=eq.' + reference + '&limit=1') as any[];
  if (!o) return Response.json({error: 'unknown order'}, {status: 404});
  const rows = await rest('order_items?select=product_name,quantity,unit_price,list_price,is_upsell,product:products(image_url)&order_id=eq.' + o.id + '&order=is_upsell.asc') as any[];
  const items = rows.map(r => ({...r, image: r.product?.image_url || null}));
  const [pay] = await rest('payments?select=method,channel,status&order_id=eq.' + o.id + '&limit=1') as any[];
  const paid = o.payment_status === 'paid';
  const method = pay?.method === 'mpesa' ? 'M-Pesa' : pay?.method === 'card' ? 'Card' : pay?.method === 'bank' ? 'Bank transfer' : 'Paystack';
  const hasEmail = realEmail(o.email);
  const tag = (paid ? 'paid' : 'new') + (resend ? '-' + String(resend).slice(0, 20) : '');
  const sent: string[] = [];
  const s = shopEmail(o, items, {method, paid, realEmail: hasEmail});
  await send({from: FROM, to: SHOP_TO, subject: s.subject, html: s.html, text: s.text, ...(hasEmail ? {reply_to: o.email} : {})}, `order-${o.reference}-shop-${tag}`);
  sent.push('shop');
  if (hasEmail) {
    const c = customerEmail(o, items, {method, paid});
    await send({from: FROM, to: [o.email], subject: c.subject, html: c.html, text: c.text, reply_to: SHOP_TO[0]}, `order-${o.reference}-customer-${tag}`);
    sent.push('customer');
  }
  return Response.json({reference: o.reference, sent});
});
