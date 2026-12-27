'use client';
import {useEffect,useRef,useState} from 'react';import Link from 'next/link';import Image from 'next/image';
import type {Lite} from '../lib/scales';import {priceLabel,productWhatsappLink} from '../lib/contact.mjs';import {brandedPhoto} from '../lib/photo.mjs';import {StoreIcon} from './StoreIcon';import {addToCart} from './Cart';
/** One quick view window for the whole site. Cards open it with the wsk-quick event. */
export function QuickView(){const ref=useRef<HTMLDialogElement>(null);const [p,setP]=useState<Lite|null>(null);
  useEffect(()=>{const on=(e:Event)=>{setP((e as CustomEvent<Lite>).detail);ref.current?.showModal()};window.addEventListener('wsk-quick',on);return()=>window.removeEventListener('wsk-quick',on)},[]);
  const close=()=>ref.current?.close();
  const rows:[string,string][]=p?([['Capacity',p.cap],['Readability',p.read],['Type',p.type],['Display',p.display],['Power',p.power],['Units',p.units]] as [string,string][]).filter(r=>r[1]):[];
  return <dialog ref={ref} className="ws-dialog" aria-label={p?'Quick view: '+p.name:'Quick view'} onClick={e=>{if(e.target===ref.current)close()}}>{p&&<div className="ws-qv">
    <button type="button" className="ws-round ws-close" onClick={close} aria-label="Close quick view"><StoreIcon name="close" size={20}/></button>
    <div className="ws-qv-media">{p.image&&<Image src={brandedPhoto(p.image)} alt={p.alt} fill sizes="360px" className="ws-photo"/>}</div>
    <div><h2>{p.name}</h2><p className="ws-price"><strong className={p.now>0?'':'is-call'}>{priceLabel(p.now)}</strong></p><p>{p.short}</p><dl className="ws-facts">{rows.map(([k,v])=><div key={k}><dt>{k}</dt><dd>{v}</dd></div>)}</dl>
      <div className="ws-row">{p.now>0&&<button type="button" className="ws-btn" onClick={()=>{addToCart({slug:p.slug,name:p.name,price:p.now,image:p.image},1,true);close()}}>Add to cart</button>}<a className="ws-btn is-wa" href={productWhatsappLink({name:p.name,price:p.now,slug:p.slug,variantLabel:p.variant})} target="_blank" rel="noopener noreferrer"><StoreIcon name="chat" size={19}/>WhatsApp</a><Link className="ws-text" href={'/product/'+p.slug+'/'} onClick={close}>See full details</Link></div></div></div>}</dialog>}
