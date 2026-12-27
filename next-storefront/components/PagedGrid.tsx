'use client';
import {useRef,useState} from 'react';import type {Lite} from '../lib/scales';import {ScaleGrid} from './ScaleCard';import {Pager} from './Pager';
/** A product grid split into pages without leaving the page. */
export function PagedGrid({products,per=8}:{products:Lite[];per?:number}){const [page,setPage]=useState(1);const top=useRef<HTMLDivElement>(null);const go=(n:number)=>{setPage(n);top.current?.scrollIntoView({block:'start',behavior:'smooth'})};return <div ref={top} className="pgr-top"><ScaleGrid products={products.slice((page-1)*per,page*per)}/><Pager page={page} pages={Math.ceil(products.length/per)} total={products.length} per={per} onGo={go}/></div>}
