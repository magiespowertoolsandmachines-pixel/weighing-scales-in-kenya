// After a deploy the server starts with nothing prepared, so the first visitor to each page would wait.
// This visits every page in the sitemap and its photos once, quietly, right after start.
export async function register(){
  if(process.env.NEXT_RUNTIME!=='nodejs'||process.env.NODE_ENV!=='production'||process.env.WARM_UP==='0')return;
  const base='http://127.0.0.1:'+(process.env.PORT||3000);
  const get=async(p:string)=>{try{const r=await fetch(base+p,{cache:'no-store',redirect:'manual',signal:AbortSignal.timeout(20000)});return r.ok?await r.text():''}catch{return ''}};
  const paths=(xml:string)=>[...xml.matchAll(/<loc>https?:\/\/[^/<]+([^<]*)<\/loc>/g)].map(m=>m[1]||'/');
  setTimeout(async()=>{
    let maps:string[]=[];for(let i=0;i<5&&!maps.length;i++){maps=paths(await get('/sitemap.xml'));if(!maps.length)await new Promise(r=>setTimeout(r,3000))}
    const pages=new Set(['/']);for(const m of maps)for(const p of paths(await get(m)))pages.add(p);
    const photos=new Set<string>();const queue=[...pages];
    // Two at a time keeps the server free for real visitors.
    await Promise.all([0,1].map(async()=>{for(let p=queue.shift();p;p=queue.shift())for(const m of (await get(p)).matchAll(/\/photos\/card-v2\/[^\s"',\\]+\.webp/g))photos.add(m[0])}));
    for(const p of photos)await get(p);
    console.log('[warm-up] '+pages.size+' pages and '+photos.size+' photos ready');
  },2500).unref?.();
}
