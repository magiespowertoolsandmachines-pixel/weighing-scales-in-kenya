import Link from './HoverLink';import {StoreIcon} from './StoreIcon';
type Props={page:number;pages:number;total?:number;per?:number;noun?:string;href?:(n:number)=>string;onGo?:(n:number)=>void};
/** Page numbers with a progress line. With href they are real links Google can follow; with onGo they are buttons for filtered lists. */
export function Pager({page,pages,total,per,noun='scales',href,onGo}:Props){if(pages<=1)return null;
  const near=[...new Set([1,page-1,page,page+1,pages])].filter(n=>n>=1&&n<=pages).sort((a,b)=>a-b);if(near[1]===3)near.splice(1,0,2);if(near.at(-2)===pages-2)near.splice(-1,0,pages-1);
  const to=(n:number,body:React.ReactNode,cls:string,label:string,rel?:string)=>onGo?<button type="button" className={cls} aria-label={label} onClick={()=>onGo(n)}>{body}</button>:<Link href={href!(n)} className={cls} aria-label={label} rel={rel}>{body}</Link>;
  const end=total&&per?Math.min(page*per,total):0;
  return <nav className="pgr" aria-label="Pagination">{total&&per?<div className="pgr-info"><p>Showing <strong>{(page-1)*per+1} to {end}</strong> of <strong>{total}</strong> {noun}</p><span aria-hidden="true"><i style={{width:Math.round(end/total*100)+'%'}}/></span></div>:null}
    <div className="pgr-row">{page>1?to(page-1,<><StoreIcon name="arrow-right" size={18}/><span>Previous</span></>,'pgr-step is-prev','Previous page','prev'):<span className="pgr-step is-prev is-off" aria-hidden="true"><StoreIcon name="arrow-right" size={18}/><span>Previous</span></span>}
      <ol>{near.map((n,i)=><li key={n}>{i>0&&n-near[i-1]>1&&<span className="pgr-gap" aria-hidden="true">…</span>}{n===page?<span className="pgr-n" aria-current="page">{n}</span>:to(n,n,'pgr-n','Page '+n)}</li>)}</ol>
      {page<pages?to(page+1,<><span>Next</span><StoreIcon name="arrow-right" size={18}/></>,'pgr-step is-next','Next page','next'):<span className="pgr-step is-next is-off" aria-hidden="true"><span>Next</span><StoreIcon name="arrow-right" size={18}/></span>}</div></nav>}
