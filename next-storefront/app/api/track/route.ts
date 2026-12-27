import {NextResponse} from 'next/server';import {projectUrl,projectPublishableKey} from '../../../lib/browser-config.mjs';
export const dynamic='force-dynamic';
// Order tracking. The order number and phone number must both match one order.
export async function POST(req:Request){
  let b:{reference?:unknown;phone?:unknown};try{const raw=await req.text();if(raw.length>500)throw Error();b=JSON.parse(raw)}catch{return NextResponse.json({error:'Invalid request'},{status:400})}
  const reference=String(b.reference??'').trim().toUpperCase(),phone=String(b.phone??'').trim();
  if(!/^WSK-\d{6}-[A-F0-9]{6}$/.test(reference))return NextResponse.json({error:'Check the order number. It looks like WSK-261227-ABC123.'},{status:400});
  try{const r=await fetch(projectUrl+'/rest/v1/rpc/track_order',{method:'POST',headers:{apikey:projectPublishableKey,'Content-Type':'application/json'},body:JSON.stringify({p_reference:reference,p_phone:phone}),cache:'no-store'});const j=await r.json().catch(()=>null);
    if(!r.ok)throw Error();if(!j)return NextResponse.json({error:'We could not find that order number with that phone number.'},{status:404});return NextResponse.json(j,{headers:{'Cache-Control':'no-store'}})}catch{return NextResponse.json({error:'We could not check that order. Please try again.'},{status:502})}
}
