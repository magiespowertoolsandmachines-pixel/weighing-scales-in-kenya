// Builds one cached icon file from the Hugeicons set. Run "node scripts/icons.mjs" after changing the list in lib/icon-names.json,
// and raise the version in components/StoreIcon.tsx and below so browsers fetch the new file.
import {readFileSync,writeFileSync} from 'node:fs';import * as set from '@hugeicons/core-free-icons';
const names=JSON.parse(readFileSync(new URL('../lib/icon-names.json',import.meta.url)));
const kebab=k=>k.replace(/[A-Z]/g,m=>'-'+m.toLowerCase());
const shape=([tag,a])=>'<'+tag+Object.entries(a).filter(([k])=>k!=='key'&&k!=='strokeWidth').map(([k,v])=>` ${kebab(k)}="${v}"`).join('')+'/>';
const out='<svg xmlns="http://www.w3.org/2000/svg">'+Object.entries(names).map(([n,i])=>{if(!set[i])throw Error('Unknown icon '+i);return `<symbol id="${n}" viewBox="0 0 24 24" fill="none">${set[i].map(shape).join('')}</symbol>`}).join('')+'</svg>';
writeFileSync(new URL('../public/brand/icons-v1.svg',import.meta.url),out);console.log(Object.keys(names).length+' icons, '+out.length+' bytes');
