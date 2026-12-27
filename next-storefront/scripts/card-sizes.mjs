// Shopper copies of the photos in public/catalogue, with our faded logo: trimmed cards at four widths and one full-size view.
// The clean originals in public/catalogue are what Google gets. Run after adding a photo to public/catalogue/card.
import {mkdir,readdir,readFile,writeFile} from 'node:fs/promises';import sharp from 'sharp';import {addWatermark} from '../lib/watermark.mjs';
const root=new URL('../public/catalogue/',import.meta.url).pathname,out=root+'logo/';await mkdir(out+'full',{recursive:true});
for(const f of (await readdir(root+'card')).filter(f=>f.endsWith('.webp'))){
  await writeFile(out+'full/'+f,await addWatermark(await readFile(root+f)));
  const marked=await addWatermark(await readFile(root+'card/'+f));await writeFile(out+f,marked);
  for(const w of [240,480,640]){await mkdir(out+w,{recursive:true});await sharp(marked).resize({width:w,withoutEnlargement:true}).webp({quality:80}).toFile(out+w+'/'+f)}
}
