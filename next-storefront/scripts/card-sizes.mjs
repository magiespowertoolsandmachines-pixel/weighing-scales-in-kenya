// Small copies of the shop photos in public/catalogue/card (240px, 480px and 640px wide). Run after adding a photo there.
import {mkdir,readdir} from 'node:fs/promises';import sharp from 'sharp';
const dir=new URL('../public/catalogue/card/',import.meta.url).pathname;
for(const w of [240,480,640]){await mkdir(dir+w,{recursive:true});for(const f of (await readdir(dir)).filter(f=>f.endsWith('.webp')))await sharp(dir+f).resize({width:w,withoutEnlargement:true}).webp({quality:80}).toFile(dir+w+'/'+f)}
