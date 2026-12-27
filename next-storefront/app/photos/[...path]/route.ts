import {originalCard,originalPhoto} from '../../../lib/photo.mjs';import {addWatermark,trimCard} from '../../../lib/watermark.mjs';
export const runtime='nodejs';
// Serves a stored product photo with the Weighing Scales Kenya logo on it. The original file is never changed.
export async function GET(_req:Request,{params}:{params:Promise<{path:string[]}>}){
  const {path}=await params;const card=originalCard(path);const src=card??originalPhoto(path);if(!src)return new Response('Not found',{status:404});
  const r=await fetch(src,{cache:'no-store'}).catch(()=>null);
  if(!r?.ok)return new Response('Photo unavailable',{status:r&&r.status<500?404:502,headers:{'Cache-Control':'no-store'}});
  const original=Buffer.from(await r.arrayBuffer());
  try{return new Response(new Uint8Array(await (card?trimCard:addWatermark)(original)),{headers:{'Content-Type':'image/webp','Cache-Control':'public, max-age=2592000, stale-while-revalidate=86400'}})}
  // A photo without the logo is better than a missing photo.
  catch(e){console.error('[photos] photo not prepared',src,(e as Error)?.message);return new Response(original,{headers:{'Content-Type':r.headers.get('content-type')||'image/jpeg','Cache-Control':'public, max-age=300'}})}
}
