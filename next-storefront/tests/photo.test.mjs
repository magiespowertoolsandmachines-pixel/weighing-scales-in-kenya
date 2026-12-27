import test from 'node:test';import assert from 'node:assert/strict';import sharp from 'sharp';
import {brandedPhoto,cardSet,originalCard,originalPhoto,thumbPhoto} from '../lib/photo.mjs';import {addWatermark,trimCard} from '../lib/watermark.mjs';import {buildMerchantFeed,feedItem} from '../lib/merchant-feed.mjs';
const base='https://ufubyejxybgjfoifqqfz.supabase.co/storage/v1/object/public/product-images/';
test('product photos get a shop address that leads back to the same original',()=>{
  for(const p of ['maggies/saw-1.jpg','total/drill.webp','a1.PNG']){const b=brandedPhoto(base+p);assert.ok(b.startsWith('/photos/'));assert.equal(originalPhoto(b.split('/').slice(2)),base+p)}
  assert.equal(brandedPhoto('/brand/logo.webp'),'/brand/logo.webp');assert.equal(brandedPhoto(null),null);
});
test('the photo address only opens files from the product photo folder',()=>{
  for(const s of [['v3','..','secret.jpg.webp'],['v3','x.svg.webp'],['v3','a','','b.jpg.webp'],['v0','a.jpg.webp'],['v3'],[]])assert.equal(originalPhoto(s),null);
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

test('shoppers see the logo copy and Google gets the clean original',()=>{
  const p='/catalogue/dt-580.webp';assert.equal(brandedPhoto(p),'/catalogue/logo/full/dt-580.webp');assert.ok(cardSet(p).srcSet.split(', ').every(x=>x.startsWith('/catalogue/logo/')));assert.equal(thumbPhoto(p),'/catalogue/logo/240/dt-580.webp');
  const item={id:'1',slug:'a',name:'A',price:100,salePrice:null,stock:1,image:p,images:[p],specs:[],features:[],description:'',shortDescription:'',brand:'',gtin:'',mpn:'',category:null};
  assert.ok(feedItem(item,{site:'https://x.test'}).includes('<g:image_link>https://x.test'+p));
});
test('one photo never stands for two products in the feed, and heavy scales leave out the fixed fee',()=>{
  const base={name:'A',price:100,salePrice:null,stock:1,images:['/a.webp'],image:'/a.webp',specs:[],features:[],description:'',shortDescription:'',brand:'',gtin:'',mpn:''};
  const list=[{...base,id:'1',slug:'a',category:{slug:'floor-scales',name:'Floor'}},{...base,id:'2',slug:'b',price:200,category:null},{...base,id:'3',slug:'c',image:'/c.webp',category:null}];
  const {xml,count}=buildMerchantFeed(list,{site:'https://x.test',title:'T'});assert.equal(count,2);assert.ok(xml.includes('/product/a/')&&!xml.includes('/product/b/'));assert.equal(xml.match(/<g:shipping>/g).length,1);
});

test('a photo uploaded in the admin gets the logo card straight away, and Google still gets the original',()=>{
  const src=base+'3f2a9c1e-1111-4222-8333-944455556666.jpg';const s=cardSet(src);assert.ok(s.srcSet.split(', ').every(x=>x.startsWith('/photos/card-v2/')));assert.equal(originalCard(s.src.split('/').slice(2)),src);
  assert.equal(cardSet(base+'blog/pic.jpg').srcSet,'');assert.ok(cardSet(base+'blog/pic.jpg').src.startsWith('/photos/v3/'));
});
test('alt text falls back to the product name, and a guide cover uses the guide title',async()=>{
  const {toProduct}=await import('../lib/store.mjs');const {guideCover}=await import('../lib/guides.mjs');
  const row={id:'1',slug:'new-scale',name:'New Scale 30kg',price:100,stock:1,published:true,image_url:base+'a.jpg'};
  for(const image_alt of ['','  ',null,undefined])assert.equal(toProduct({...row,image_alt}).imageAlt,'New Scale 30kg');
  assert.equal(guideCover({slug:'x',title:'My New Guide',cover_image:base+'blog/a.jpg'}).alt,'My New Guide');
});
