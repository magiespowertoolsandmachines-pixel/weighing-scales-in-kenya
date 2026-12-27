'use client';
import {useState,type ComponentProps} from 'react';import Link from 'next/link';
/** A normal link that loads the next page only when someone points at it, touches it or tabs to it.
 * Menus and product lists have hundreds of links, and loading them all up front slows phones down. */
export default function HoverLink({onMouseEnter,onTouchStart,onFocus,...p}:ComponentProps<typeof Link>){const [near,setNear]=useState(false);return <Link {...p} prefetch={near?null:false} onMouseEnter={e=>{setNear(true);onMouseEnter?.(e)}} onTouchStart={e=>{setNear(true);onTouchStart?.(e)}} onFocus={e=>{setNear(true);onFocus?.(e)}}/>}
