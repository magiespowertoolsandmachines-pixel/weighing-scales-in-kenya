import {NextResponse} from 'next/server';import {richBlocks} from '../../../components/RichText';import {autoLink} from '../../../lib/autolink.mjs';import {loadGuides,loadLinkTargets,pickGuides} from '../../../lib/linking.mjs';import {loadCategories,loadProduct,loadProducts} from '../../../lib/store.mjs';import {routeFor} from '../../../lib/content.mjs';import {LINK_LIMITS} from '../../../lib/link-limits';
// What the link engine does on every product and guide right now. Public pages only, so there is nothing private in it.
export const revalidate=300;
type Row={path:string;title:string;kind:string;links:{to:string;text:string}[];in:number};
export async function GET(){
  const [targets,list,guides,cats]=await Promise.all([loadLinkTargets(),loadProducts(),loadGuides(),loadCategories()]);const products=(await Promise.all(list.map(p=>loadProduct(p.slug)))).filter(p=>p!=null);
  const linksIn=(body:string,opt:object)=>autoLink(richBlocks(body),targets,opt).flatMap(b=>[b.text??'',...(b.items??[]),...(b.rows??[]).flat()]).flatMap(t=>[...t.matchAll(/\[([^\]]+)\]\((\/[^)\s]*)\)/g)]).map(m=>({text:m[1],to:m[2]}));
  const rows:Row[]=[...products.map(p=>({path:'/product/'+p.slug+'/',title:p.name,kind:'Product',in:0,links:[...linksIn(p.description,{max:LINK_LIMITS.product,exclude:['/product/'+p.slug+'/',p.category?'/product-category/'+p.category.slug+'/':''].filter(Boolean),avoid:[p.name]}),...pickGuides(p.name+' '+(p.category?.name??'')+'|'+p.applications.join(' '),guides).map(g=>({to:routeFor(g)!,text:g.title}))]})),
    ...guides.map(g=>({path:routeFor(g)!,title:g.title,kind:'Guide',in:0,links:linksIn(g.body,{max:LINK_LIMITS.guide,exclude:[routeFor(g)!],avoid:[g.title]})})),
    ...cats.filter(c=>targets.some(t=>t.href==='/product-category/'+c.slug+'/')).map(c=>({path:'/product-category/'+c.slug+'/',title:c.name,kind:'Category',in:0,links:pickGuides(c.name+'|'+c.description,guides).map(g=>({to:routeFor(g)!,text:g.title}))}))];
  const by=new Map(rows.map(r=>[r.path,r]));for(const r of rows)for(const to of new Set(r.links.map(l=>l.to)))if(to!==r.path&&by.has(to))by.get(to)!.in++;
  return NextResponse.json({pages:rows.length,links:rows.reduce((n,r)=>n+r.links.length,0),targets:targets.length,rows},{headers:{'X-Robots-Tag':'noindex','Cache-Control':'public, max-age=300'}});
}
