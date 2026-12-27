'use client';
import {useEffect,useState} from 'react';import Link from 'next/link';import Image from 'next/image';
import {priceLabel,productWhatsappLink} from '../lib/contact.mjs';import {cardPhoto} from '../lib/photo.mjs';import {StoreIcon} from './StoreIcon';
export type Slide={slug:string;name:string;cat:string;now:number;was:number|null;percent:number|null;image:string;alt:string;points:string[]};
function split(name:string){const w=name.split(' ');const cut=Math.ceil(w.length/2);return w.length<3?[name,'']:[w.slice(0,cut).join(' '),w.slice(cut).join(' ')]}
/** Offer slider in the Magies style. Only the visible photo is downloaded. It stops for touch, focus, hidden tabs and reduced motion. */
export function Hero({slides}:{slides:Slide[]}){
  const [i,setI]=useState(0),[hold,setHold]=useState(false);const n=slides.length;
  useEffect(()=>{if(hold||n<2||window.matchMedia('(prefers-reduced-motion: reduce)').matches)return;const t=setInterval(()=>{if(!document.hidden)setI(a=>(a+1)%n)},6500);return()=>clearInterval(t)},[hold,n]);
  if(!n)return null;const p=slides[i%n],[lead,rest]=split(p.name);const go=(k:number)=>{setHold(true);setI((k+n)%n)};
  return <section className="ws-slider" aria-roledescription="carousel" aria-label="Featured scales" onMouseEnter={()=>setHold(true)} onMouseLeave={()=>setHold(false)} onFocus={()=>setHold(true)} onTouchStart={()=>setHold(true)}>
    <div className="ws-slide" key={p.slug}><div className="ws-slide-copy"><span className="ws-kicker">{p.was?'Limited offer':p.cat}</span>
        <h2>{lead} <em>{rest}</em></h2><ul>{p.points.map(x=><li key={x}><StoreIcon name="shield" size={18}/>{x}</li>)}</ul>
        <p className="ws-slide-price">{p.was&&<del>{priceLabel(p.was)}</del>}<strong>{priceLabel(p.now)}</strong></p>
        <div className="ws-slide-go"><a className="ws-btn is-red is-big" href={productWhatsappLink({name:p.name,price:p.now,slug:p.slug})} target="_blank" rel="noopener noreferrer">Order on WhatsApp</a><Link href={'/product/'+p.slug+'/'}>View details</Link></div></div>
      <Link className="ws-slide-art" href={'/product/'+p.slug+'/'} tabIndex={-1} aria-hidden="true">{p.percent?<span className="ws-slide-off"><strong>{p.percent}%</strong>off</span>:null}<Image src={cardPhoto(p.image)} alt={p.alt} fill priority={i===0} sizes="(max-width: 700px) 100vw, (max-width: 1100px) 58vw, 640px"/></Link></div>
    {n>1&&<><button type="button" className="ws-slide-nav is-prev" aria-label="Previous scale" onClick={()=>go(i-1)}><StoreIcon name="arrow-right" size={20}/></button><button type="button" className="ws-slide-nav is-next" aria-label="Next scale" onClick={()=>go(i+1)}><StoreIcon name="arrow-right" size={20}/></button><div className="ws-slide-dots">{slides.map((x,k)=><button type="button" key={x.slug} aria-label={'Show '+x.name} aria-current={k===i?'true':undefined} onClick={()=>go(k)}/>)}</div></>}
  </section>}
