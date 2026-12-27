# Weighing Scales Kenya

Online shop for https://www.weighingscaleskenya.co.ke. Next.js storefront, staff admin at `/admin/`, Supabase database, Paystack and WhatsApp checkout, Resend emails. One Docker container.

## Run it
```bash
npm install && npx vite build --config vite.admin.config.ts
cd next-storefront && npm install && mkdir -p public/admin-static && cp -a ../dist-admin/. public/admin-static/
npm test && npm run build && npm start
```

## Hosting (HCode, Docker)
Root folder `/`, port 80, no custom build or start command.

| Setting | Where | Secret |
|---|---|---|
| `SITE_URL` = `https://www.weighingscaleskenya.co.ke` | Environment | No |
| `PAYSTACK_PUBLIC_KEY` | Environment | No |
| `PAYSTACK_SECRET_KEY` | Environment | **Yes** |
| `SUPABASE_SERVICE_ROLE_KEY` | Environment | **Yes** |
| `GOOGLE_MERCHANT_ID` | Environment, optional | No |
| `GA4_ID`, `GOOGLE_SITE_VERIFICATION` | Build arguments, optional | No |
| `SEO_NOINDEX` | Build argument: `1` for a test copy, `0` for live | No |
| `RESEND_API_KEY` | Supabase, Edge Function secrets | **Yes** |

Never commit secret values. Paystack webhook: `https://www.weighingscaleskenya.co.ke/api/paystack/webhook/`.

## Database
`supabase/00-new-shop.sql` (tables, security, checkout), `01-scales.sql` (quotes, order tracking), `02-launch-catalogue.sql` (first products). All three have been run on the live project. Do not run them again.

First staff account: sign up at `/account/register/`, then run this in the Supabase SQL editor with your email:
```sql
insert into staff_members(user_id, role) select id, 'superadmin' from auth.users where email = 'YOUR_EMAIL';
```

## How products drive the site
Capacity pages, industry pages, filters, comparison and the Scale Finder read each product's **Specifications**. Use these names in the admin: `Maximum capacity` (for example `300 kg`), `Readability`, `Scale type`, `Technology` (`Digital` or `Mechanical`), `Price computing` (`Yes`), `Power`, `Display`, `Units`. A scale with a price of `0` stays hidden from the shop until you set one.

## Feeds
`/sitemap.xml`, `/robots.txt`, `/llms.txt`, `/feeds/google-merchant.xml`
