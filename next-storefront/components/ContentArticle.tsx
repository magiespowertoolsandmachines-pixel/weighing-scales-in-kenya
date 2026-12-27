import {Crumbs} from './Crumbs';import Link from 'next/link';import {ApprovedImage} from './ApprovedImage';import {type Page,routeFor,safeFaqs} from '../lib/content.mjs';import {Faqs} from './Faqs';import {ShopMap} from './ShopMap';import {RichText,richBlocks} from './RichText';import {autoLink,type LinkTarget} from '../lib/autolink.mjs';import {abs,breadcrumbLd,clip,ldJson} from '../lib/seo.mjs';
const HUBS:Record<string,string>={blog:'Blog','knowledge-centre':'Knowledge centre',glossary:'Glossary',resources:'Resources','store-locations':'Store locations',manuals:'Manuals','manuals-datasheets':'Manuals & data sheets'};
const PAGE_TYPE:Record<string,string>={about:'AboutPage',contact:'ContactPage','store-locations':'ContactPage'};
// Each glossary heading and the text under it, as defined terms.
function termsLd(body:string){const at=abs('/glossary/');return {'@context':'https://schema.org','@type':'DefinedTermSet','@id':at+'#terms',name:'Weighing scale terms',url:at,hasDefinedTerm:body.split(/^## /m).slice(1).map(s=>{const [name,...rest]=s.split('\n');return {'@type':'DefinedTerm',name:name.trim(),description:clip(rest.join(' '),300),inDefinedTermSet:at+'#terms'}})}}
// Content pages and blog posts: Markdown from the admin rich-text editor (same renderer as product pages).
export function ContentArticle({page,links,related=[]}:{page:Page;links?:LinkTarget[];related?:Page[]}){
  const path0=routeFor(page)??'/'+page.slug+'/';const blocks=links?.length?autoLink(richBlocks(page.body),links,{max:8,exclude:[path0],avoid:[page.title]}):richBlocks(page.body),headings=blocks.filter(b=>b.kind==='h2'||b.kind==='h3');
  const path=routeFor(page)??'/'+page.slug+'/';const parts=path.split('/').filter(Boolean);const hub=parts.length===2?parts[0]:null;
  const trail:[string,string?][]=[['Home','/'],...(hub?[[HUBS[hub]??hub,'/'+hub+'/'] as [string,string]]:[]),[page.title]];
  const isPost=Boolean(hub)&&['blog','article'].includes(String(page.content_type??''));
  const main=isPost?{'@context':'https://schema.org','@type':'BlogPosting',headline:page.title,description:clip(page.meta_description||page.summary||page.body),url:abs(path),mainEntityOfPage:abs(path),image:page.cover_image||abs('/brand/logo.png'),datePublished:page.published_at||undefined,dateModified:page.modified_at||page.published_at||undefined,author:{'@type':page.author_name?'Person':'Organization',name:page.author_name||'Weighing Scales Kenya',url:abs('/about/')},inLanguage:'en-KE',isPartOf:{'@id':abs('/#website')},publisher:{'@id':abs('/#organization')}}
    :{'@context':'https://schema.org','@type':PAGE_TYPE[page.slug]??'WebPage',name:page.title,description:clip(page.meta_description||page.summary||page.body),url:abs(path),isPartOf:{'@id':abs('/#website')},...(page.modified_at?{dateModified:page.modified_at}:{}),...(PAGE_TYPE[page.slug]?{about:{'@id':abs('/#organization')}}:{})};
  return <article className={"content-article max-w-3xl rounded-2xl bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-700 p-6 sm:p-10 space-y-5"+(isPost?" blog-article":"")}>
    <script type="application/ld+json" dangerouslySetInnerHTML={ldJson([main,breadcrumbLd(trail),...(page.slug==='glossary'?[termsLd(page.body)]:[])])}/>
    <Crumbs trail={trail}/>
    <h1 className="text-3xl sm:text-4xl font-extrabold">{page.title}</h1>
    <ApprovedImage src={page.cover_image} alt={page.title}/>
    {page.author_name&&<p>By {page.author_name}</p>}{page.modified_at&&<p className="text-sm">Updated <time dateTime={page.modified_at}>{page.modified_at.slice(0,10)}</time></p>}
    {headings.length>7&&<nav aria-label="On this page" className="rounded-xl border border-slate-200 dark:border-slate-700 p-4"><strong>On this page</strong>{headings.map(b=><a key={b.id} href={'#'+b.id} className="block underline py-1">{b.text?.replace(/[*_`]/g,'')}</a>)}</nav>}
    <div className="pdp-details content-body">{isPost&&related.length>0&&blocks.length>=8?(()=>{const middle=Math.ceil(blocks.length/2);const next=blocks.findIndex((b,i)=>i>=middle&&(b.kind==='h2'||b.kind==='h3'));const split=next>0?next:middle;return <><RichText blocks={blocks.slice(0,split)} altFallback={page.title}/><aside className="blog-inline-related" aria-label="Related reading"><strong>Read also</strong>{related.slice(0,2).map(p=><Link key={p.slug} href={routeFor(p)!}>{p.title} →</Link>)}</aside><RichText blocks={blocks.slice(split)} altFallback={page.title}/></>})():<RichText blocks={blocks} altFallback={page.title}/>}</div>
    {(()=>{const f=safeFaqs(page.faqs).map(x=>[x.question,x.answer] as [string,string]);return f.length?<Faqs ld rows={f}/>:null})()}
    {(page.slug==='contact'||page.slug==='store-locations')&&<ShopMap/>}
  </article>}
