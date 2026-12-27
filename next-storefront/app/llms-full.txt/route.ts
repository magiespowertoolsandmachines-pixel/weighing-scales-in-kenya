import {SITE,BUSINESS} from '../../lib/seo.mjs';import {loadProducts} from '../../lib/store.mjs';import {indexableProducts,indexablePages} from '../../lib/sitemaps.mjs';import {loadAllPages,routeFor,safeFaqs} from '../../lib/content.mjs';
// llms-full.txt: every product and guide as plain Markdown, so an AI assistant can read the whole shop in one request.
export const revalidate=3600;
const money=(n:number)=>'KSh '+n.toLocaleString('en-KE');const links=(t:string)=>t.replace(/!\[[^\]]*\]\([^)]*\)\n?/g,'').replace(/\]\(\//g,']('+SITE+'/');const deeper=(t:string)=>t.replace(/^(#{1,3}) /gm,'##$1 ');
type Faq={question:string;answer:string};const qa=(f:Faq[])=>f.length?['','#### Questions and answers',...f.flatMap(x=>['','**'+x.question+'** '+x.answer])]:[];
export async function GET(){
  const [all,pages]=await Promise.all([loadProducts(),loadAllPages()]);const products=indexableProducts(all) as typeof all;const guides=(indexablePages(pages) as typeof pages);
  const full=await import('../../lib/store.mjs').then(m=>Promise.all(products.map(p=>m.loadProduct(p.slug)))).then(x=>x.filter(p=>p!=null));
  const out=['# '+BUSINESS.name+': full catalogue and guides','',`> ${full.length} weighing scales with prices in Kenya shillings, plus buying and care guides. Shop 1, Spiral Heights Towers Guest House, River Road, Nairobi. Phone and WhatsApp +254 728 901605. Open Monday to Saturday, 8am to 5pm.`,'',
    'Delivery: free in Nairobi CBD. Rest of Nairobi by Bolt or Uber, other counties by G4S in 1 to 3 working days, from KSh 1,000. Payment: M-Pesa or card. Returns: tell us within 7 days. Prices can change, so check the product page before you quote one.','','## Products',
    ...full.flatMap(p=>['','### '+p.name,'- Page: '+SITE+'/product/'+p.slug+'/','- Price: '+money(p.salePrice??p.price)+(p.salePrice!=null&&p.salePrice<p.price?' (usual price '+money(p.price)+')':''),'- Availability: '+(p.stock>0?'in stock':'ask for availability'),...(p.brand?['- Brand: '+p.brand]:[]),...(p.category?['- Type: '+p.category.name]:[]),...p.specs.map(([k,v])=>`- ${k}: ${v}`),'',p.shortDescription,'',deeper(links(p.description)),...qa(p.faqs)]),
    '','## Guides and information',...guides.flatMap(g=>['','### '+g.title,'Page: '+SITE+routeFor(g),'',deeper(links(g.body)),...qa(safeFaqs(g.faqs))]),''].join('\n');
  return new Response(out,{headers:{'Content-Type':'text/plain; charset=utf-8','Cache-Control':'public, max-age=3600'}});
}
