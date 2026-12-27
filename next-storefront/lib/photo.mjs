// Shop-facing product photos carry the Weighing Scales Kenya logo (added by app/photos). Safe to import in client components.
// Google must keep getting the clean originals: Merchant Center rejects photos with an added store logo, so the
// product feed, structured data, share image and image sitemap use the stored URL and never this helper.
const BUCKET='/storage/v1/object/public/product-images/';
const HOST='https://ufubyejxybgjfoifqqfz.supabase.co';
// Raise the version whenever the logo or its style changes, so browsers and caches fetch new copies.
export const PHOTO_VERSION='v3';
const SAFE=/^[a-zA-Z0-9_/-]+\.(?:png|jpe?g|webp)$/i;
export function brandedPhoto(src){
  // Photos kept with the site have ready-made copies with the logo (scripts/card-sizes.mjs). /catalogue/name.webp stays clean for Google.
  const own=/^\/catalogue\/(?:card\/)?([a-z0-9-]+)\.webp$/.exec(String(src??''));if(own&&CARD.has(own[1]))return '/catalogue/logo/full/'+own[1]+'.webp';
  if(typeof src!=='string'||!src.startsWith(HOST+BUCKET))return src;
  const path=src.slice((HOST+BUCKET).length);
  return SAFE.test(path)?'/photos/'+PHOTO_VERSION+'/'+path+'.webp':src;
}
/** Path segments after /photos/ back to the stored original, or null when they are not a product photo. */
export function originalPhoto(segments){
  const [version,...rest]=Array.isArray(segments)?segments:[];const joined=rest.join('/');
  if(version!==PHOTO_VERSION||!joined.endsWith('.webp'))return null;
  const path=joined.slice(0,-5);
  return SAFE.test(path)&&!path.includes('//')?HOST+BUCKET+path:null;
}

// Shop photos trimmed close to the scale, so they fill the cards. Google, the full-screen view and the feed keep the originals.
const CARD=new Set(['acs-40-pole','acs-flat','analogue-kitchen-scale','constant-14192-682c','constant-14192-683c','constant-40kg-flat','constant-pocket-scales','constant-pole-scale','crane-300kg-black-close','crane-300kg-black','crane-500kg','crane-ocs-m','dt-580','dt-610','floor-scale-1-tonne','fuzion-bx200','hannson-dial-scale','kinlee-dt01','mini-crane-200kg-close','platform-300kg-guard','platform-300kg','platform-600kg','portable-hanging-scale-50kg-box','portable-hanging-scale-50kg','price-scale-banana','price-scale-tomato','sf-400-kitchen-scale','wireless-platform']);
// Every product photo in the bucket, including each new upload from the admin (saved at the top level), gets the same
// treatment: trimmed, fitted and marked with the logo. Blog pictures (blog/…) are not cut.
const PRODUCT=/^(?:(?:scales|products)\/)?[a-zA-Z0-9_-]+\.(?:png|jpe?g|webp)$/i;
// Stored photos under scales/ get the same treatment on the fly: /photos/card-v2/… trims the white border (app/photos).
export const CARD_VERSION='card-v2';
/** Path after /photos/ for a trimmed copy: card-v2/[240|480|640/]scales/name.jpg.webp */
export function cardWidth(segments){return Array.isArray(segments)&&/^(240|480|640)$/.test(segments[1]||'')?Number(segments[1]):900}
export function originalCard(segments){const [version,...all]=Array.isArray(segments)?segments:[];const rest=/^(240|480|640)$/.test(all[0]||'')?all.slice(1):all;const joined=rest.join('/');if(version!==CARD_VERSION||!joined.endsWith('.webp'))return null;const path=joined.slice(0,-5);return PRODUCT.test(path)&&!path.includes('//')?HOST+BUCKET+path:null}
export function cardPhoto(src){if(typeof src==='string'&&src.startsWith(HOST+BUCKET)&&PRODUCT.test(src.slice((HOST+BUCKET).length)))return '/photos/'+CARD_VERSION+'/'+src.slice((HOST+BUCKET).length)+'.webp';const m=/^\/catalogue\/(?:card\/)?([a-z0-9-]+)\.webp$/.exec(String(src??''));return m&&CARD.has(m[1])?'/catalogue/logo/'+m[1]+'.webp':brandedPhoto(src)}
/** Smallest copy, for search results, the cart and other thumbnails. */
export function thumbPhoto(src){const s=cardSet(src);return s.srcSet?s.srcSet.split(' ')[0]:brandedPhoto(src)}

/** Address and ready-made widths of a card photo. srcSet is empty for photos that still need the image optimiser. */
export function cardSet(src){const u=cardPhoto(src);const s=/^\/catalogue\/logo\/([a-z0-9-]+\.webp)$/.exec(String(u));const d=String(u).startsWith('/photos/'+CARD_VERSION+'/')?String(u).slice(('/photos/'+CARD_VERSION+'/').length):null;
  const at=w=>s?'/catalogue/logo/'+(w<900?w+'/':'')+s[1]:'/photos/'+CARD_VERSION+'/'+(w<900?w+'/':'')+d;
  return s||d?{src:at(480),srcSet:[240,480,640,900].map(w=>at(w)+' '+w+'w').join(', ')}:{src:u,srcSet:''}}
