'use client';
// Wishlist, comparison and recently viewed lists. Kept in this browser only.
import {useSyncExternalStore} from 'react';
type Name='wish'|'compare'|'recent';const LIMIT:Record<Name,number>={wish:60,compare:4,recent:12};
const cache:Partial<Record<Name,string[]>>={};const EVT='wsk-lists';const empty:string[]=[];
const key=(n:Name)=>'wsk-'+n+'-v1';
function read(n:Name){if(cache[n])return cache[n]!;let v:string[]=[];try{const j=JSON.parse(localStorage.getItem(key(n))||'[]');if(Array.isArray(j))v=j.filter(x=>typeof x==='string'&&/^[a-z0-9-]+$/.test(x)).slice(0,LIMIT[n])}catch{}cache[n]=v;return v}
function write(n:Name,v:string[]){cache[n]=v;try{localStorage.setItem(key(n),JSON.stringify(v))}catch{}window.dispatchEvent(new Event(EVT))}
function subscribe(cb:()=>void){const on=(e:StorageEvent)=>{if(e.key?.startsWith('wsk-')){delete cache.wish;delete cache.compare;delete cache.recent;cb()}};window.addEventListener(EVT,cb);window.addEventListener('storage',on);return()=>{window.removeEventListener(EVT,cb);window.removeEventListener('storage',on)}}
export function useList(n:Name){return useSyncExternalStore(subscribe,()=>read(n),()=>empty)}
/** Adds or removes a product. Returns false when the comparison list is already full. */
export function toggleList(n:Name,slug:string){const v=read(n);if(v.includes(slug)){write(n,v.filter(x=>x!==slug));return true}if(v.length>=LIMIT[n]&&n==='compare')return false;write(n,[slug,...v].slice(0,LIMIT[n]));return true}
export function clearList(n:Name){write(n,[])}
export function markViewed(slug:string){const v=read('recent');if(v[0]!==slug)write('recent',[slug,...v.filter(x=>x!==slug)].slice(0,LIMIT.recent))}
