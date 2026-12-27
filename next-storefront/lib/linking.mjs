// The automatic internal-link engine: gathers every indexable page as a possible link target, finds the best guides for a
// page, and reports which pages link where (shown in the admin under SEO, Editorial link audit).
import {loadBrands,loadCategories,loadProducts} from './store.mjs';import {indexableBrands,indexableCategories,indexablePages,indexableProducts} from './sitemaps.mjs';import {loadAllPages,routeFor} from './content.mjs';import {linkTargets} from './autolink.mjs';
export async function loadGuides(){return indexablePages(await loadAllPages()).filter(p=>/^\/blog\/./.test(routeFor(p)))}
export async function loadLinkTargets(){try{
  const [categories,products,brands,guides,{capacitiesOf,forIndustry,INDUSTRIES,lite},{COLLECTIONS,collectionRows}]=await Promise.all([loadCategories(),loadProducts(),loadBrands(),loadGuides(),import('./scales.ts'),import('./collections.ts')]);const rows=products.map(lite);
  return linkTargets({categories:indexableCategories(categories,products),brands:indexableBrands(products,brands),products:indexableProducts(products),guides:guides.map(g=>({href:routeFor(g),title:g.title,tags:g.tags})),
    capacities:capacitiesOf(rows).filter(c=>c.rows.length>1),types:COLLECTIONS.filter(c=>collectionRows(rows,c).length),industries:INDUSTRIES.filter(i=>forIndustry(rows,i).length)})}catch(e){console.error('[links]',e?.message);return []}}
const COMMON=new Set('weighing weigh scale scales kenya with from that this your what which need does have best kinds guide sizes choose choosing model models digital price prices capacity simple using into when they them more than each before and the for how'.split(' '));
const tokens=t=>new Set(String(t??'').toLowerCase().match(/[a-z]{4,}|\d+kg/g)?.map(w=>w.replace(/s$/,'')).filter(w=>!COMMON.has(w)&&!COMMON.has(w+'s'))??[]);
/** The guides that share most words with a page. Title and tags count three times as much as
 * the summary, and words before a | (the page's own name) count double. */
export function pickGuides(text,guides,n=3){const [name,more='']=String(text??'').split('|');const main=tokens(name),own=new Set([...main,...tokens(more)]);const scored=guides.map(g=>{const strong=tokens(g.title+' '+(g.tags||[]).join(' ')),weak=tokens(g.summary);let s=0;for(const w of own)s+=(strong.has(w)?3:weak.has(w)?1:0)*(main.has(w)?2:1);return {g,s}}).sort((a,b)=>b.s-a.s||a.g.slug.localeCompare(b.g.slug));
  const good=scored.filter(x=>x.s>2);const spare=['what-size-weighing-scale-do-i-need','how-to-check-if-a-weighing-scale-is-accurate','how-to-maintain-a-weighing-scale'];
  return [...good,...scored.filter(x=>x.s<=2&&spare.includes(x.g.slug)).sort((a,b)=>spare.indexOf(a.g.slug)-spare.indexOf(b.g.slug))].slice(0,n).map(x=>x.g)}
