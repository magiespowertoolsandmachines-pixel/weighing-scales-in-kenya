import {Pager} from './Pager';
export const PER_PAGE=12;
export function pageFrom(v:string|string[]|undefined){const n=Number(Array.isArray(v)?v[0]:v);return Number.isInteger(n)&&n>1?n:1}
export function paged<T>(items:T[],page:number){const pages=Math.max(1,Math.ceil(items.length/PER_PAGE));const p=Math.min(page,pages);return {items:items.slice((p-1)*PER_PAGE,p*PER_PAGE),page:p,pages,from:items.length?(p-1)*PER_PAGE+1:0,to:Math.min(p*PER_PAGE,items.length),total:items.length}}
// Crawlable pagination: real <a href> links with ?page=N (page 1 = clean URL).
export function Pagination({base,page,pages,total,per=PER_PAGE,noun,extra='',query=false}:{base:string;page:number;pages:number;total?:number;per?:number;noun?:string;extra?:string;query?:boolean}){const href=(n:number)=>query?base+(n>1?'?page='+n+(extra?'&'+extra:''):(extra?'?'+extra:'')):base+(n>1?'page/'+n+'/':'');return <Pager page={page} pages={pages} total={total} per={per} noun={noun} href={href}/>}
import {SITE,robotsFor,clip} from '../lib/seo.mjs';
export const site=SITE;
export function pagedMeta(path:string,page:number,title:string,description:string,noindex=false){const url=site+path+(page>1?'page/'+page+'/':'');const t=page>1?`${title}, Page ${page} | Weighing Scales Kenya`:title.length>44?title:`${title} | Weighing Scales Kenya`;const d=clip(page>1?`Page ${page}: ${description}`:description);return {title:{absolute:t},description:d,alternates:{canonical:url},robots:robotsFor(noindex),openGraph:{type:'website' as const,url,title:t,description:d}}}
