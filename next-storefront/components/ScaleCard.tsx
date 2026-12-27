'use client';
import {useState} from 'react';import Link from './HoverLink';import {CARD_SIZES,MAIN_SIZES,Photo} from './Photo';import {fetchPhoto} from './PhotoWarmer';import {cardSet} from '../lib/photo.mjs';
import type {Lite} from '../lib/scales';import {priceLabel,productWhatsappLink} from '../lib/contact.mjs';
import {toggleList,useList} from '../lib/lists';import {StoreIcon} from './StoreIcon';import {AddToCart,BuyNow} from './Cart';
export const cartItem=(p:Lite)=>({slug:p.slug,name:p.name,price:p.now,image:p.image});
export function WishButton({slug,name,full=false}:{slug:string;name:string;full?:boolean}){const on=useList('wish').includes(slug);return <button type="button" className={(full?'ws-link-btn':'ws-round')+(on?' is-on':'')} aria-pressed={on} aria-label={(on?'Remove ':'Save ')+name+(on?' from wishlist':' to wishlist')} onClick={()=>toggleList('wish',slug)}><StoreIcon name="heart" size={19}/>{full&&(on?'Saved':'Save')}</button>}
export function CompareButton({slug,name,full=false}:{slug:string;name:string;full?:boolean}){const on=useList('compare').includes(slug);const [msg,setMsg]=useState('');return <><button type="button" className={(full?'ws-link-btn':'ws-round')+(on?' is-on':'')} aria-pressed={on} aria-label={(on?'Remove ':'Add ')+name+(on?' from comparison':' to comparison')} onClick={()=>{if(!toggleList('compare',slug)){setMsg('You can compare 4 scales at a time. Remove one first.');setTimeout(()=>setMsg(''),3200)}}}><StoreIcon name="compare" size={19}/>{full&&(on?'Comparing':'Compare')}</button>{msg&&<span className="ws-toast" role="status">{msg}</span>}</>}
/** Product card in the Magies Power Tools style: double teal frame, centred text, Buy now, cart and WhatsApp. */
export function ScaleCard({p,eager=false}:{p:Lite;eager?:boolean}){
  const href='/product/'+p.slug+'/';
  // Pointing at or touching a card fetches the large photo, so the product page opens with it ready.
  const ahead=()=>{if(p.image){const s=cardSet(p.image);fetchPhoto(s.srcSet,s.src,MAIN_SIZES)}};
  return <article className="shop-card ws-mcard" onMouseEnter={ahead} onTouchStart={ahead}>
    <div className="shop-card-frame"><Link href={href} className="shop-card-media" aria-label={'View '+p.name}>
      {p.best?<span className="shop-ribbon">Bestseller</span>:p.isNew?<span className="shop-ribbon is-new">New</span>:null}{p.percent?<span className="shop-badge">−{p.percent}%</span>:null}
      {p.image?<Photo src={p.image} alt={p.alt} sizes={CARD_SIZES} eager={eager} className="shop-card-photo"/>:<span className="shop-card-noimage"><StoreIcon name="scale" size={40}/>Photo coming soon</span>}</Link>
      <div className="ws-mcard-tools"><WishButton slug={p.slug} name={p.name}/><CompareButton slug={p.slug} name={p.name}/><button type="button" className="ws-round ws-quick" aria-label={'Quick view of '+p.name} onClick={()=>window.dispatchEvent(new CustomEvent('wsk-quick',{detail:p}))}><StoreIcon name="view" size={19}/></button></div></div>
    <div className="shop-card-body">
      <span className="shop-card-cat">{p.cat||p.brand}</span>
      <h3><Link href={href}>{p.name}</Link></h3>
      <p className="shop-price">{p.was?<del>{priceLabel(p.was)}</del>:null}<strong>{priceLabel(p.now)}</strong></p>
      <p className={'shop-stock'+(p.inStock?'':' shop-stock-ask')}><span/>{p.inStock?'In stock':'Ask for availability'}</p>
      <div className="shop-card-actions"><BuyNow className="shop-btn" item={cartItem(p)}/><AddToCart item={cartItem(p)}/>
        <a className="shop-wa" href={productWhatsappLink({name:p.name,price:p.now,slug:p.slug,variantLabel:p.variant})} target="_blank" rel="noopener noreferrer" aria-label={'Order '+p.name+' on WhatsApp'}><StoreIcon name="chat" size={22}/></a></div>
    </div></article>;
}
export function ScaleGrid({products,eager=0}:{products:Lite[];eager?:number}){return <div className="ws-grid">{products.map((p,i)=><ScaleCard key={p.slug} p={p} eager={i<eager}/>)}</div>}
