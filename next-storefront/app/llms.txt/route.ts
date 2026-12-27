import {SITE,BUSINESS} from '../../lib/seo.mjs';import {loadCategories,loadProducts,loadBrands,categoryTree,productsInCategory} from '../../lib/store.mjs';import {indexableBrands} from '../../lib/sitemaps.mjs';import {COLLECTIONS,collectionRows} from '../../lib/collections';import {lite} from '../../lib/scales';import {loadAllPages,routeFor} from '../../lib/content.mjs';
// llms.txt (llmstxt.org): a plain-Markdown guide to the site for AI assistants and answer engines.
export const revalidate=3600;
export async function GET(){
  const [cats,products,brands,pages]=await Promise.all([loadCategories(),loadProducts(),loadBrands(),loadAllPages()]);
  const tree=categoryTree(cats).filter(c=>productsInCategory(products,cats,c.slug).length);
  const line=(name:string,path:string,desc?:string)=>`- [${name}](${SITE}${path})${desc?': '+desc.replace(/\s+/g,' ').trim():''}`;
  const short=(t:string)=>t.length>160?t.slice(0,157).replace(/\s+\S*$/,'')+'…':t;
  const posts=pages.filter(p=>!p.noindex&&routeFor(p)?.split('/').filter(Boolean).length===2);
  const body=[`# ${BUSINESS.name}`,'',`> Weighing scale shop on River Road, Nairobi, Kenya. Sells digital, platform, floor, crane, hanging, kitchen, pocket and body weight scales. Prices are in Kenya shillings (KSh). Delivery to every county in Kenya. Payment by M-Pesa, card, cash or bank transfer.`,'',
    `Contact: phone and WhatsApp +254 728 901605${BUSINESS.email?', email '+BUSINESS.email:''}. Address: Shop 1, Spiral Heights Towers Guest House, River Road, Nairobi, Kenya. ${products.length} products listed.`,'',
    '## Shop',line('All products','/shop/','every product with price and availability'),line('Price list','/price-list/','current prices by type and capacity'),line('All categories','/categories/'),...COLLECTIONS.map(c=>({c,r:collectionRows(products.map(lite),c)})).filter(x=>x.r.length).map(({c,r})=>line(c.h1,'/weighing-scales/'+c.slug+'/',r.length+' models')),line('Shop by brand','/brands/'),line('Shop by capacity','/capacity/','from 300g to 2 tonnes'),line('Shop by industry','/industry/','scales for butcheries, farms, bakeries and more'),line('Scale Finder','/scale-finder/','questions that match a load to a scale'),line('Request a quotation','/request-a-quote/'),'',
    '## Product categories',...tree.flatMap(c=>[line(c.name,'/product-category/'+c.slug+'/',short(c.description)),...c.children.filter(k=>productsInCategory(products,cats,k.slug).length).map(k=>'  '+line(k.name,'/product-category/'+k.slug+'/'))]),'',
    '## Brands',...indexableBrands(products,brands).map(b=>line(b.name,'/brands/'+b.slug+'/',`${b.count} product${b.count===1?'':'s'}`)),'',
    '## Customer information',line('About Weighing Scales Kenya','/about/'),line('Contact and directions','/contact/'),line('Delivery and payment','/delivery-payments/'),line('Returns and refunds','/returns-refunds/'),line('Warranty policy','/warranty-policy/'),line('Privacy policy','/privacy-policy/'),line('Terms and conditions','/terms-and-conditions/'),'',
    '## Guides',line('How to choose a weighing scale','/knowledge-centre/'),line('Questions and answers','/faqs/'),line('Weighing terms explained','/glossary/'),...posts.slice(0,50).map(p=>line(p.title,routeFor(p)!,p.summary?short(p.summary):undefined)),'',
    '## Full text',line('Every product and guide in one file','/llms-full.txt','names, prices, stock, specifications, descriptions, questions and answers'),line('Product feed','/feeds/google-merchant.xml','XML feed with price and availability'),'',
    '## Optional',line('XML sitemap','/sitemap.xml','full list of product, category, brand and page URLs'),''].join('\n');
  return new Response(body,{headers:{'Content-Type':'text/plain; charset=utf-8','Cache-Control':'public, max-age=3600'}});
}
