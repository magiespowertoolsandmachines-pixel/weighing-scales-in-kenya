import test from 'node:test';import assert from 'node:assert/strict';import sharp from 'sharp';
import {brandedPhoto,originalPhoto} from '../lib/photo.mjs';import {addWatermark,trimCard} from '../lib/watermark.mjs';import {feedItem} from '../lib/merchant-feed.mjs';
const base='https://ufubyejxybgjfoifqqfz.supabase.co/storage/v1/object/public/product-images/';
test('product photos get a shop address that leads back to the same original',()=>{
  for(const p of ['maggies/saw-1.jpg','total/drill.webp','a1.PNG']){const b=brandedPhoto(base+p);assert.ok(b.startsWith('/photos/'));assert.equal(originalPhoto(b.split('/').slice(2)),base+p)}
  assert.equal(brandedPhoto('/brand/logo.webp'),'/brand/logo.webp');assert.equal(brandedPhoto(null),null);
});
test('the photo address only opens files from the product photo folder',()=>{
  for(const s of [['v2','..','secret.jpg.webp'],['v2','x.svg.webp'],['v2','a','','b.jpg.webp'],['v0','a.jpg.webp'],['v2'],[]])assert.equal(originalPhoto(s),null);
});
test('the logo is added at every photo shape without breaking',async()=>{
  for(const [width,height] of [[1000,1000],[500,500],[1280,300],[200,900],[60,40],[3000,2000]]){
    const src=await sharp({create:{width,height,channels:3,background:'#406080'}}).jpeg().toBuffer();const out=await addWatermark(src);const m=await sharp(out).metadata();
    assert.equal(m.format,'webp');assert.ok(m.width<=1600);const s=await sharp(out).stats();assert.ok(s.channels[0].max>130,'logo visible at '+width+'x'+height);
  }
});
test('the Google feed keeps the clean photo',()=>{
  const image=base+'maggies/saw-1.jpg';const xml=feedItem({id:'1',slug:'saw',name:'Saw',price:100,salePrice:null,stock:1,image,images:[image,base+'maggies/saw-2.jpg'],specs:[],description:'',shortDescription:'',brand:'Total',gtin:'',mpn:'',category:null},{site:'https://x.test'});
  assert.ok(xml.includes(image));assert.ok(!xml.includes('/photos/'));
});

test('card copy is square and close to the product',async()=>{const box=await sharp({create:{width:100,height:300,channels:3,background:'#c03020'}}).png().toBuffer();const src=await sharp({create:{width:800,height:800,channels:3,background:'#fff'}}).composite([{input:box,left:350,top:250}]).jpeg().toBuffer();const m=await sharp(await trimCard(src)).metadata();assert.equal(m.width,m.height);assert.ok(m.width>300&&m.width<340)});
