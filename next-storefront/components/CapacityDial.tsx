'use client';
// The home page signature: slide to the weight you need and the dial, the count and the scales below follow.
import {useMemo,useState} from 'react';import Link from 'next/link';import Image from 'next/image';
import type {Lite} from '../lib/scales';type Pick5=Pick<Lite,'slug'|'name'|'kg'|'now'|'image'>;import {kgLabel} from '../lib/scales';import {priceLabel} from '../lib/contact.mjs';import {brandedPhoto} from '../lib/photo.mjs';
const STOPS=[.1,.3,.5,1,2,5,10,20,30,40,50,100,150,200,300,500,600,1000];
export function CapacityDial({products}:{products:Pick5[]}){
  const [i,setI]=useState(8);const kg=STOPS[i];const angle=-120+i/(STOPS.length-1)*240;
  const rows=useMemo(()=>products.filter(p=>p.kg!=null&&p.kg>=kg).sort((a,b)=>a.kg!-b.kg!||Number(b.now>0)-Number(a.now>0)||a.now-b.now),[products,kg]);
  return <div className="ws-dial">
    <svg viewBox="0 0 220 176" aria-hidden="true" className="ws-dial-face">{STOPS.map((s,n)=>{const a=(-120+n/(STOPS.length-1)*240)*Math.PI/180;const big=[0,3,6,11,14,17].includes(n);const r1=big?74:79,r2=88;return <g key={s}><line x1={110+Math.sin(a)*r1} y1={104-Math.cos(a)*r1} x2={110+Math.sin(a)*r2} y2={104-Math.cos(a)*r2} className={n<=i?'is-past':''} strokeWidth={big?4:2.4}/>{big&&<text x={110+Math.sin(a)*60} y={108-Math.cos(a)*60} textAnchor="middle">{kgLabel(s).replace(' tonne','t')}</text>}</g>})}
      <g style={{transform:`rotate(${angle}deg)`,transformOrigin:'110px 104px'}} className="ws-needle"><path d="M110 34 L115 104 L105 104 Z"/></g><circle cx="110" cy="104" r="11" className="ws-hub"/><circle cx="110" cy="104" r="4.5" fill="#fff"/></svg>
    <label className="ws-dial-label" htmlFor="ws-load">What is the heaviest thing you weigh?</label>
    <output htmlFor="ws-load" className="ws-dial-out">{kgLabel(kg)}</output>
    <input id="ws-load" type="range" min={0} max={STOPS.length-1} step={1} value={i} onChange={e=>setI(Number(e.target.value))} aria-valuetext={kgLabel(kg)}/>
    <ul className="ws-dial-list" aria-live="polite">{rows.slice(0,3).map(p=><li key={p.slug}><Link href={'/product/'+p.slug+'/'}>{p.image&&<Image src={brandedPhoto(p.image)} alt="" width={52} height={52}/>}<span><strong>{p.name}</strong><small>{priceLabel(p.now)}</small></span></Link></li>)}{!rows.length&&<li>No listed scale is rated this high. <Link href="/request-a-quote/">Ask us for one</Link></li>}</ul>
    <Link className="ws-text" href="/scale-finder/">Answer a few questions for a closer match</Link></div>}
