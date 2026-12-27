// Ready-made cover pictures for the guides (scripts/guide-covers.py). A cover chosen in the admin always wins.
import {approvedImage} from './public-preview.mjs';
const COVERS=Object.freeze({
  'types-of-weighing-scales':'Platform scale, counter scale and dial hanging scale side by side',
  '30kg-vs-40kg-digital-weighing-scales':'DT-580 30kg scale next to a Constant 40kg scale',
  'how-to-check-if-a-weighing-scale-is-accurate':'Pocket scale with a metal test weight, next to a platform scale',
  'what-size-weighing-scale-do-i-need':'10kg kitchen scale, 40kg counter scale and 600kg platform scale',
  'how-to-choose-a-crane-scale':'300kg, 500kg and 200kg digital crane scales',
  'weighing-scale-calibration-costs-in-kenya':'Platform scale and price computing scale used for trade',
  'digital-vs-mechanical-weighing-scales':'Digital counter scale next to a Hannson dial scale',
  'how-to-maintain-a-weighing-scale':'Counter scale and wireless platform scale',
  'common-weighing-scale-problems':'Compact digital scale and a 300kg platform scale',
  'weighbridge-prices-in-kenya':'1 tonne floor scale and 600kg platform scale',
  'where-to-buy-weighing-scales-in-kenya':'Body scale, price computing scale and crane scale with their boxes',
  'best-weighing-scales-for-luggage':'50kg portable luggage scale and its box',
  'how-to-spot-a-cheating-weighing-scale':'Counter scale with a customer display, next to a flat scale',
  'best-weighing-scales-for-kitchen-and-baking':'SF-400 kitchen scale and DT-610 compact scale',
  'platform-scale-vs-bench-scale':'600kg platform scale next to a small bench scale',
  'how-to-choose-a-bathroom-weighing-scale':'Kinlee DT01 mechanical bathroom scale and its box'
});
/** @returns {{src:string,alt:string}|null} */
export function guideCover(page){const own=approvedImage(page?.cover_image);if(own)return {src:own,alt:page.title};return page&&Object.hasOwn(COVERS,page.slug)?{src:'/guides/'+page.slug+'.webp',alt:COVERS[page.slug]}:null}
