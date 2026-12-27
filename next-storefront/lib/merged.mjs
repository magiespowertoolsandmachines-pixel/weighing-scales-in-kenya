// Guides that targeted the same searches as a shop page. Each one now answers with a permanent redirect to the page
// that should rank, is left out of the blog, sitemaps and llms.txt, and links to it are rewritten to the new address.
export const MERGED=Object.freeze({
  'weighing-scale-prices-in-kenya':'/price-list/',
  'platform-scale-prices-in-kenya':'/product-category/platform-scales/',
  'best-digital-weighing-scales-in-kenya':'/weighing-scales/digital/',
  'best-weighing-scales-for-butcheries':'/industry/butcheries/',
  'best-weighing-scales-for-farmers':'/industry/agriculture/',
  'best-weighing-scales-for-grocery-shops':'/industry/grocery-stores/',
  'best-weighing-scales-for-supermarkets':'/industry/supermarkets/',
  'weighing-scales-for-gold-and-jewellery':'/industry/jewellery-businesses/',
  'how-to-choose-a-weighing-scale':'/knowledge-centre/'
});
export const mergedRedirects=()=>[...Object.entries(MERGED).map(([slug,to])=>({source:'/blog/'+slug,destination:to,statusCode:301})),{source:'/product-category/precision-scales/:rest*',destination:'/product-category/pocket-scales/',statusCode:301}];
export function relink(body){return String(body??'').replace(/\]\(\/blog\/([a-z0-9-]+)\/\)/g,(m,s)=>Object.hasOwn(MERGED,s)?']('+MERGED[s]+')':m).replaceAll('](/product-category/precision-scales/)','](/product-category/pocket-scales/)')}
