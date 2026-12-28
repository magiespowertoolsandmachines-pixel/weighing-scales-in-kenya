import Link from './HoverLink';
/** Links from a size, industry, brand or type page up to the categories its scales belong to, biggest first.
 * It follows the products, so a new scale or category links itself. */
export function CategoryLinks({rows,max=6}:{rows:{cat:string;catSlug:string}[];max?:number}){const m=new Map<string,{name:string;n:number}>();for(const r of rows)if(r.catSlug&&r.catSlug!=='uncategorized')m.set(r.catSlug,{name:r.cat,n:(m.get(r.catSlug)?.n??0)+1});
  const list=[...m.entries()].sort((a,b)=>b[1].n-a[1].n||a[0].localeCompare(b[0])).slice(0,max);if(!list.length)return null;
  return <nav className="ws-chips ws-catlinks" aria-label="Categories for these scales"><span>See the full range</span>{list.map(([slug,c])=><Link key={slug} href={'/product-category/'+slug+'/'}>{c.name}</Link>)}</nav>}
