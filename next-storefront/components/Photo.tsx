import Image from 'next/image';import {cardSet} from '../lib/photo.mjs';
type Props={src:string;alt:string;sizes:string;className?:string;eager?:boolean;width?:number;height?:number};
/** Product photo for cards, menus and the banner. Ready-made sizes come straight from the server or browser cache; other photos use the image optimiser. */
export function Photo({src,alt,sizes,className,eager=false,width,height}:Props){const s=cardSet(src);
  if(!s.srcSet)return width&&height?<Image src={s.src} alt={alt} width={width} height={height} className={className}/>:<Image src={s.src} alt={alt} fill sizes={sizes} className={className} priority={eager}/>;
  const fill=!width?{position:'absolute' as const,inset:0,width:'100%',height:'100%'}:undefined;
  // eslint-disable-next-line @next/next/no-img-element
  return <img src={s.src} srcSet={s.srcSet} sizes={sizes} alt={alt} width={width} height={height} className={className} style={fill} decoding="async" loading={eager?'eager':'lazy'} fetchPriority={eager?'high':undefined}/>}
