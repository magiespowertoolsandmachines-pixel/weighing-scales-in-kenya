// The scales that get extra links from the home page and the guides. One per search need, so they never compete with
// each other. Chosen on search demand, price and having their own clear photo; replace with real best sellers once orders show them.
export const TOP_PICKS=Object.freeze(['acs-30kg-price-computing-scale-pole-display','300kg-platform-scale-small-base-with-guards','sf-400-digital-kitchen-scale','kinlee-dt01-mechanical-personal-scale','50kg-portable-digital-hanging-scale','constant-14192-682c-300g-pocket-scale','600kg-platform-weighing-scale','salter-100kg-dial-hanging-scale']);
const rank=p=>{const i=TOP_PICKS.indexOf(p.slug);return p.bestSeller?-1:i>=0?i:p.featured?99:100};
/** Real best sellers first, then the top picks, then other featured scales. */
export function byPick(rows){return [...rows].sort((a,b)=>rank(a)-rank(b))}
/** Scales to show under a guide: the strongest one from each category it talks about, then the next strongest. */
export function guidePicks(groups,n=4){const out=[];const lists=groups.map(g=>byPick(g.filter(p=>p.image)));for(let i=0;out.length<n&&lists.some(l=>l[i]);i++)for(const l of lists)if(l[i]&&out.length<n&&!out.includes(l[i]))out.push(l[i]);return out}
