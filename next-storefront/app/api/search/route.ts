import {NextResponse} from 'next/server';import {loadProducts,loadCategories,productsInCategory} from '../../../lib/store.mjs';import {lite,searchLite} from '../../../lib/scales';
export const dynamic='force-dynamic';
export async function GET(req:Request){const u=new URL(req.url);const q=(u.searchParams.get('q')||'').slice(0,100),cat=u.searchParams.get('cat')||'';const [ps,cs]=await Promise.all([loadProducts(),loadCategories()]);const pool=cat&&cs.some(c=>c.slug===cat)?productsInCategory(ps,cs,cat):ps;
  return NextResponse.json({hits:searchLite(pool.map(lite),q).slice(0,6).map(({slug,name,now,image})=>({slug,name,now,image}))},{headers:{'Cache-Control':'public, max-age=60','X-Robots-Tag':'noindex'}})}
