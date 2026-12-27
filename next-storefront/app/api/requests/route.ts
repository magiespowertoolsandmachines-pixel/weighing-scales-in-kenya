import {NextResponse} from 'next/server';import {projectUrl,projectPublishableKey} from '../../../lib/browser-config.mjs';
export const dynamic='force-dynamic';
// Saves a quote, contact, warranty or return request. The database function checks every field again and limits repeats.
export async function POST(req:Request){
  let b:Record<string,unknown>;try{const raw=await req.text();if(raw.length>20000)throw Error();b=JSON.parse(raw);if(!b||typeof b!=='object')throw Error()}catch{return NextResponse.json({error:'Invalid request'},{status:400})}
  if(String(b.website??''))return NextResponse.json({reference:'REQ-RECEIVED'});// hidden field: only spam robots fill it in
  delete b.website;
  try{const r=await fetch(projectUrl+'/rest/v1/rpc/submit_web_request',{method:'POST',headers:{apikey:projectPublishableKey,'Content-Type':'application/json'},body:JSON.stringify({p:b}),cache:'no-store'});const j=await r.json().catch(()=>null);
    if(!r.ok||!j?.reference){const m=String(j?.message??'');return NextResponse.json({error:j?.code==='P0001'&&m?m+'.':'We could not send your request. Please WhatsApp us on +254 728 901605.'},{status:400})}
    return NextResponse.json({reference:j.reference},{headers:{'Cache-Control':'no-store'}})}catch{return NextResponse.json({error:'We could not send your request. Please WhatsApp us on +254 728 901605.'},{status:502})}
}
