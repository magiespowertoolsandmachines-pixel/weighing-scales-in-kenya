'use client';
import {useState} from 'react';import Link from 'next/link';import Image from 'next/image';
import type {Lite} from '../lib/scales';import {kgLabel} from '../lib/scales';import {priceLabel,productWhatsappLink} from '../lib/contact.mjs';import {brandedPhoto} from '../lib/photo.mjs';
import {toggleList,useList} from '../lib/lists';import {StoreIcon} from './StoreIcon';import {addToCart} from './Cart';
export const cartItem=(p:Lite)=>({slug:p.slug,name:p.name,price:p.now,image:p.image});
export function WishButton({slug,name,full=false}:{slug:string;name:string;full?:boolean}){const on=useList('wish').includes(slug);return <button type="button" className={(full?'ws-link-btn':'ws-round')+(on?' is-on':'')} aria-pressed={on} aria-label={(on?'Remove ':'Save ')+name+(on?' from wishlist':' to wishlist')} onClick={()=>toggleList('wish',slug)}><StoreIcon name="heart" size={19}/>{full&&(on?'Saved':'Save')}</button>}
export function CompareButton({slug,name,full=false}:{slug:string;name:string;full?:boolean}){const on=useList('compare').includes(slug);const [msg,setMsg]=useState('');return <><button type="button" className={(full?'ws-link-btn':'ws-round')+(on?' is-on':'')} aria-pressed={on} aria-label={(on?'Remove ':'Add ')+name+(on?' from comparison':' to comparison')} onClick={()=>{if(!toggleList('compare',slug)){setMsg('You can compare 4 scales at a time. Remove one first.');setTimeout(()=>setMsg(''),3200)}}}><StoreIcon name="compare" size={19}/>{full&&(on?'Comparing':'Compare')}</button>{msg&&<span className="ws-toast" role="status">{msg}</span>}</>}
export function ScaleCard({p,eager=false}:{p:Lite;eager?:boolean}){
  const href='/product/'+p.slug+'/';const [added,setAdded]=useState(false);
  return <article className="ws-card">
    <div className="ws-card-media"><Link href={href} tabIndex={-1} aria-hidden="true">{p.image?<Image src={brandedPhoto(p.image)} alt={p.alt} fill sizes="(max-width: 700px) 46vw, (max-width: 1100px) 30vw, 270px" loading={eager?'eager':'lazy'} className="ws-photo"/>:<span className="ws-nophoto"><StoreIcon name="scale" size={44}/>Photo coming soon</span>}
      {p.image2&&<Image src={brandedPhoto(p.image2)} alt="" fill sizes="(max-width: 700px) 46vw, 270px" loading="lazy" className="ws-photo ws-photo-2"/>}</Link>
      <div className="ws-badges">{p.percent?<span className="is-sale">{p.percent}% off</span>:null}{p.best?<span>Best seller</span>:p.isNew?<span>New</span>:null}{!p.inStock&&<span className="is-out">Available on order</span>}</div>
      <div className="ws-card-tools"><WishButton slug={p.slug} name={p.name}/><CompareButton slug={p.slug} name={p.name}/><button type="button" className="ws-round ws-quick" aria-label={'Quick view of '+p.name} onClick={()=>window.dispatchEvent(new CustomEvent('wsk-quick',{detail:p}))}><StoreIcon name="view" size={19}/></button></div></div>
    <div className="ws-card-body">
      <p className="ws-card-meta">{p.kg?<strong>{kgLabel(p.kg)}</strong>:null}<span>{p.brand||p.cat}</span></p>
      <h3><Link href={href}>{p.name}</Link></h3>
      <p className="ws-price">{p.now>0?<><strong>{priceLabel(p.now)}</strong>{p.was?<del>{priceLabel(p.was)}</del>:null}</>:<strong className="is-call">Call for price</strong>}</p>
      <p className={'ws-stock'+(p.inStock?'':' is-ask')}>{p.inStock?'In stock':'Ask for availability'}</p>
      <div className="ws-card-buy">{p.now>0?<button type="button" className="ws-btn" onClick={()=>{addToCart(cartItem(p));setAdded(true);setTimeout(()=>setAdded(false),1600)}}>{added?'Added':'Add to cart'}</button>:<Link className="ws-btn is-line" href={'/request-a-quote/?product='+p.slug} rel="nofollow">Get price</Link>}
        <a className="ws-wa" href={productWhatsappLink({name:p.name,price:p.now,slug:p.slug,variantLabel:p.variant})} target="_blank" rel="noopener noreferrer" aria-label={'Ask about '+p.name+' on WhatsApp'}><StoreIcon name="chat" size={21}/></a></div>
    </div></article>;
}
export function ScaleGrid({products,eager=0}:{products:Lite[];eager?:number}){return <div className="ws-grid">{products.map((p,i)=><ScaleCard key={p.slug} p={p} eager={i<eager}/>)}</div>}
