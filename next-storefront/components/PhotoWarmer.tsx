'use client';
import {useEffect} from 'react';import {usePathname} from 'next/navigation';
/** Once the page itself has loaded, fetch the remaining product photos in the background, so they are already there when
 * someone scrolls or opens a menu. Skipped when the visitor has turned on data saving. */
export function PhotoWarmer(){const path=usePathname();
  useEffect(()=>{if((navigator as unknown as {connection?:{saveData?:boolean}}).connection?.saveData)return;let t=0;
    const run=()=>{t=window.setTimeout(()=>document.querySelectorAll<HTMLImageElement>('img[data-photo][loading=lazy]').forEach(i=>{i.fetchPriority='low';i.loading='eager'}),250)};
    if(document.readyState==='complete')run();else window.addEventListener('load',run,{once:true});
    return()=>{clearTimeout(t);window.removeEventListener('load',run)}},[path]);
  return null}
/** Fetch a photo ahead of time, in the same size the next page will ask for. */
const done=new Set<string>();
export function fetchPhoto(srcSet:string,src:string,sizes:string){if(!srcSet||done.has(src+sizes))return;done.add(src+sizes);const i=new Image();i.fetchPriority='low';i.sizes=sizes;i.srcset=srcSet;i.src=src}
