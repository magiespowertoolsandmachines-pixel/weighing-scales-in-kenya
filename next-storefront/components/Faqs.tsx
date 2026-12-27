import {faqPageLd,ldJson} from '../lib/seo.mjs';
// Answers repeated on many pages (delivery, stamping) are marked up once, on /faqs/, and stay out of the other pages' data.
const SHARED=/deliver|stamped|certified/i;
export function Faqs({rows,title='Questions and answers',ld=false}:{rows:[string,string][];title?:string;ld?:boolean}){const own=ld?rows.filter(([q])=>!SHARED.test(q)):[];return <section className="ws-section ws-faqs">{own.length>0&&<script type="application/ld+json" dangerouslySetInnerHTML={ldJson(faqPageLd(own))}/>}<h2>{title}</h2><div>{rows.map(([q,a])=><details key={q}><summary>{q}</summary><p>{a}</p></details>)}</div></section>}
