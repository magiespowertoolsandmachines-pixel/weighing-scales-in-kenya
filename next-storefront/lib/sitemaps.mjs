// XML sitemaps: one index plus product, category, brand, page and blog sitemaps.
// Only published, indexable, self-canonical URLs are listed; drafts, deleted and redirected URLs drop out automatically.
import {SITE,abs,INDEXABLE} from './seo.mjs';
import {loadProducts,loadCategories,loadBrands,brandList,productsInCategory} from './store.mjs';
import {loadAllPages,routeFor,canonicalMetadata} from './content.mjs';
import {guideCover} from './guides.mjs';
import {companyPages} from './company-information.mjs';

// One file per kind of page, so Search Console shows how each group is indexed.
export const SITEMAPS=['products','categories','types','capacities','industries','brands','pages','blog'];
const HIDDEN_CATEGORIES=new Set(['uncategorized']);
export const STATIC_PAGES=['/','/shop/','/categories/','/brands/','/capacity/','/industry/','/scale-finder/','/request-a-quote/','/price-list/','/faqs/'];

const esc=s=>String(s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;').replace(/'/g,'&apos;');
// Listing pages change when products change. Every other fixed page is sent without a date unless its own edit date is known:
// Google stops trusting lastmod on the whole site when it finds dates that do not match real changes.
export const LISTING_PAGES=new Set(['/','/shop/','/categories/','/brands/','/capacity/','/industry/','/price-list/','/offers/']);
// Dates only (YYYY-MM-DD), as in Google's own examples, using the Kenyan day.
export function day(v){const d=new Date(v??NaN);return Number.isFinite(d.getTime())?new Date(d.getTime()+3*36e5).toISOString().slice(0,10):undefined}
function latest(...vals){return vals.map(day).filter(Boolean).sort().at(-1)}
function urlset(entries,images=false){return '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"'+(images?' xmlns:image="http://www.google.com/schemas/sitemap-image/1.1"':'')+'>\n'+entries.map(e=>'<url><loc>'+esc(abs(e.path))+'</loc>'+(e.lastmod?'<lastmod>'+e.lastmod+'</lastmod>':'')+(e.images||[]).slice(0,10).map(i=>'<image:image><image:loc>'+esc(i)+'</image:loc></image:image>').join('')+'</url>').join('\n')+'\n</urlset>\n'}

/** Product URLs that should be indexed (exported for tests and the SEO audit). */
export function indexableProducts(products){return products.filter(p=>!p.noindex&&(!p.canonicalUrl||p.canonicalUrl.replace(/^https?:\/\/(www\.)?/,'')===abs('/product/'+p.slug+'/').replace(/^https?:\/\/(www\.)?/,'')))}
export function indexableCategories(categories,products){return categories.filter(c=>!c.noindex&&!HIDDEN_CATEGORIES.has(c.slug)&&productsInCategory(products,categories,c.slug).length>0)}
// A brand with one product is left out: the product's own page is the one that should rank.
export function indexableBrands(products,brands){const off=new Set(brands.filter(b=>b.noindex||!b.description).map(b=>b.slug));return brandList(products).filter(b=>!off.has(b.slug)&&b.count>1)}
export function indexablePages(pages){return pages.filter(p=>!p.noindex&&routeFor(p)&&canonicalMetadata(p)===abs(routeFor(p)))}

export async function sitemapIndex(){const parts=await Promise.all(SITEMAPS.map(async n=>{const xml=await sitemap(n)??'';if(!xml.includes('<url>'))return '';const last=[...xml.matchAll(/<lastmod>([^<]+)<\/lastmod>/g)].map(m=>m[1]).sort().at(-1);return '<sitemap><loc>'+esc(SITE+'/sitemaps/'+n+'.xml')+'</loc>'+(last?'<lastmod>'+last+'</lastmod>':'')+'</sitemap>'}));return '<?xml version="1.0" encoding="UTF-8"?>\n<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n'+parts.filter(Boolean).join('\n')+'\n</sitemapindex>\n'}

export async function sitemap(name){
  if(!INDEXABLE)return urlset([]);
  if(name==='products'){const ps=indexableProducts(await loadProducts());return urlset(ps.map(p=>({path:'/product/'+p.slug+'/',lastmod:latest(p.updatedAt,p.createdAt),images:p.images.map(x=>abs(x))})),true)}
  if(name==='categories'){const [cs,ps]=await Promise.all([loadCategories(),loadProducts()]);return urlset(indexableCategories(cs,ps).map(c=>({path:'/product-category/'+c.slug+'/',lastmod:latest(c.updatedAt,...productsInCategory(ps,cs,c.slug).map(p=>p.updatedAt))})))}
  if(name==='brands'){const [ps,bs]=await Promise.all([loadProducts(),loadBrands()]);return urlset(indexableBrands(ps,bs).map(b=>({path:'/brands/'+b.slug+'/',lastmod:latest(bs.find(x=>x.slug===b.slug)?.updatedAt,...ps.filter(p=>p.brandSlug===b.slug).map(p=>p.updatedAt))})))}
  // Capacity and industry landing pages exist only while products match them.
  if(['types','capacities','industries'].includes(name)){
    const {capacitiesOf,forIndustry,INDUSTRIES,lite}=await import('./scales.ts');const ps=await loadProducts();const rows=ps.map(lite);
    const when=list=>latest(...ps.filter(p=>list.some(x=>x.slug===p.slug)).map(p=>p.updatedAt));
    if(name==='types'){const {COLLECTIONS,collectionRows}=await import('./collections.ts');return urlset(COLLECTIONS.map(c=>({c,r:collectionRows(rows,c)})).filter(x=>x.r.length).map(x=>({path:'/weighing-scales/'+x.c.slug+'/',lastmod:when(x.r)})))}
    // A capacity with a single model is noindex: its product page is the one that should rank.
    if(name==='capacities')return urlset(capacitiesOf(rows).filter(c=>c.rows.length>1).map(c=>({path:'/capacity/'+c.slug+'/',lastmod:when(c.rows)})));
    return urlset(INDUSTRIES.map(i=>({i,r:forIndustry(rows,i)})).filter(x=>x.r.length).map(x=>({path:'/industry/'+x.i.slug+'/',lastmod:when(x.r)})));
  }
  if(name==='pages'||name==='blog'){const [pages,ps]=await Promise.all([loadAllPages(process.env,fetch,{strict:true}),name==='pages'?loadProducts():Promise.resolve([])]);const rows=indexablePages(pages).filter(p=>{const depth=routeFor(p).split('/').filter(Boolean).length;return name==='pages'?depth===1:depth===2});
    const newest=latest(...ps.map(p=>p.updatedAt));const newestGuide=latest(...indexablePages(pages).filter(p=>routeFor(p).startsWith('/blog/')).map(p=>p.modified_at??p.published_at));const dbPaths=new Set(pages.map(p=>routeFor(p)));const fallback=name==='pages'?companyPages().map(c=>'/'+c.slug+'/').filter(x=>x!=='/returns-warranty/'&&!dbPaths.has(x)&&!pages.some(p=>'/'+p.slug+'/'===x)):[];
    const statics=name==='pages'?[...STATIC_PAGES,...(ps.some(p=>p.salePrice!=null)?['/offers/']:[]),...fallback].filter(s=>!rows.some(r=>routeFor(r)===s)).map(path=>({path,lastmod:LISTING_PAGES.has(path)?newest:path==='/blog/'?newestGuide:undefined})):[];
    return urlset([...statics,...rows.map(p=>({path:routeFor(p),lastmod:routeFor(p)==='/blog/'?newestGuide:latest(p.modified_at,p.published_at),images:guideCover(p)?[abs(guideCover(p).src)]:[]}))],true)}
  return null;
}
