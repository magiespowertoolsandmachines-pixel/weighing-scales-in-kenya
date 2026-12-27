import {Crumbs} from './Crumbs';import {breadcrumbLd,ldJson} from '../lib/seo.mjs';
/** Breadcrumb, H1 and intro used at the top of every shop page. */
export function PageHead({trail,title,intro,children,extraLd=[]}:{trail:[string,string?][];title:React.ReactNode;intro?:React.ReactNode;children?:React.ReactNode;extraLd?:Record<string,unknown>[]}){return <header className="ws-pagehead"><script type="application/ld+json" dangerouslySetInnerHTML={ldJson([breadcrumbLd(trail.map(([n,u],i)=>i===trail.length-1?[n]:[n,u])),...extraLd])}/>
  <Crumbs trail={trail}/><h1>{title}</h1>{intro&&<p>{intro}</p>}{children}</header>}
