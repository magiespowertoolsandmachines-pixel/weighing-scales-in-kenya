// Automatic contextual internal links for article bodies and product descriptions.
// Rules follow Google's link guidance and common safe practice:
// - link words that are already in the sentence (never insert keywords), descriptive and short;
// - the most specific phrase in a paragraph wins, and each target page is linked at most once per page;
// - at most one automatic link per paragraph or list item, so links are spaced out with context;
// - a word-count cap (about one link per 110 words) plus a hard cap per page type;
// - never link a page to itself, never inside headings, existing links or code;
// - only link to indexable pages that have products, with no ambiguous single words.

// Brand names that are also everyday words link only as "Total scales", never as "total".
const AMBIGUOUS_BRANDS = new Set(['constant', 'fuzion', 'total']);
const SKIP_CATEGORIES = new Set(['generic', 'total', 'uncategorized']);
const esc = s => s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');

function variants(name) {
  const n = name.toLowerCase().replace(/&/g, 'and').replace(/\s+/g, ' ').trim();
  const out = new Set([n]);
  if (/s$/.test(n) && !/ss$/.test(n)) out.add(n.replace(/s$/, '')); else out.add(n + 's');
  // A single word is only safe in its plural form ("grinders", not "drill" or "level").
  return [...out].filter(v => v.includes(' ') ? v.length >= 6 : v.length >= 7 && /s$/.test(v));
}

// Other everyday names for the main types. New categories work without an entry here.
const ALSO = {
  'price-computing-scales': ['price computing scale', 'counter scale', 'counter scales'],
  'platform-scales': ['platform weighing scale', 'platform weighing scales'],
  'floor-scales': ['floor weighing scale'],
  'crane-scales': ['digital crane scale', 'crane weighing scale'],
  'hanging-scales': ['hook scale', 'hook scales', 'dial hanging scale', 'dial hanging scales'],
  'kitchen-scales': ['kitchen weighing scale', 'dial kitchen scale', 'dial kitchen scales', 'digital kitchen scale'],
  'pocket-scales': ['pocket scale', 'pocket scales', 'precision scales'],
  'body-weight-scales': ['bathroom scale', 'bathroom scales', 'body scale', 'body scales']
};
const clean = s => String(s ?? '').toLowerCase().replace(/&/g, 'and').replace(/[^a-z0-9 .-]+/g, ' ').replace(/\s+/g, ' ').trim();
const ING = { choose: 'choosing', check: 'checking', maintain: 'maintaining', use: 'using', weigh: 'weighing', spot: 'spotting', buy: 'buying' };
/** Words that may link to a guide: its tags from the admin, plus phrases taken from its title. */
export function guidePhrases(g) {
  const title = clean(g.title).replace(/ in kenya$/, '').replace(/ and their uses$/, '').replace(/ at home$/, '');
  const out = new Set((g.tags || []).map(clean));
  const verb = /^how to (\w+) (.+)$/.exec(title);
  if (verb) { out.add(verb[1] + ' ' + verb[2]); if (ING[verb[1]]) out.add(ING[verb[1]] + ' ' + verb[2]) } else out.add(title);
  return [...out].filter(p => p.length >= 6 && (p.includes(' ') || (g.tags || []).map(clean).includes(p)));
}
/** A product is linked by its model code (SF-400, TESA3301) or by its name up to the first comma. */
export function productPhrases(p) {
  const codes = String(p.name).match(/\b(?:\d{4,}-\d+[A-Z]?|[A-Z]{2,}\d[\w-]*|[A-Z]{2,}-[A-Z]?\d*)(?![\w-])/g) || [];
  const short = clean(String(p.name).split(',')[0]);
  return [...new Set([...codes.filter(c => c.length >= 4).map(c => c.toLowerCase()), ...(short.split(' ').length >= 3 ? [short] : [])])];
}

/** Build link targets from the live catalogue, so new categories, products, sizes and guides join by themselves. */
export function linkTargets({ categories = [], brands = [], products = [], guides = [], capacities = [], types = [], industries = [] } = {}) {
  const targets = [], used = new Set();
  const add = t => { const phrases = [...new Set(t.phrases)].filter(p => p && !used.has(p.toLowerCase())); if (phrases.length) { phrases.forEach(p => used.add(p.toLowerCase())); targets.push({ ...t, phrases }) } };
  for (const c of categories) {
    if (!c?.slug || SKIP_CATEGORIES.has(c.slug)) continue;
    add({ href: '/product-category/' + c.slug + '/', phrases: [...variants(c.name), ...(ALSO[c.slug] || [])], kind: 'category' });
  }
  for (const b of brands) {
    if (!b?.slug || !b.name || b.name.length < 3) continue;
    add({ href: '/brands/' + b.slug + '/', phrases: AMBIGUOUS_BRANDS.has(b.name.toLowerCase()) ? [b.name + ' scales'] : [b.name + ' scales', b.name], kind: 'brand', caseSensitive: true });
  }
  for (const g of guides) add({ href: g.href, phrases: guidePhrases(g), kind: 'guide' });
  // A code shared by two products points to neither.
  const seen = new Map(); for (const p of products) for (const x of productPhrases(p)) seen.set(x, (seen.get(x) || 0) + 1);
  for (const p of products) add({ href: '/product/' + p.slug + '/', phrases: productPhrases(p).filter(x => seen.get(x) === 1), kind: 'product' });
  for (const t of types) add({ href: '/weighing-scales/' + t.slug + '/', phrases: [clean(t.h1).replace(/ in kenya$/, ''), clean(t.name)], kind: 'type' });
  for (const c of capacities) add({ href: '/capacity/' + c.slug + '/', phrases: [' weighing scales', ' weighing scale', ' scales', ' scale'].map(x => clean(c.label) + x), kind: 'capacity' });
  for (const i of industries) add({ href: '/industry/' + i.slug + '/', phrases: variants(i.name).filter(x => x.endsWith('s')), kind: 'industry' });
  add({ href: '/scale-finder/', phrases: ['scale finder', 'choose a scale'], kind: 'tool' });
  add({ href: '/price-list/', phrases: ['price list'], kind: 'tool' });
  add({ href: '/glossary/', phrases: ['readability', 'load cell'], kind: 'tool' });
  add({ href: '/', phrases: ['weighing scales in kenya'], kind: 'home' });
  return targets;
}
// Not more than this many links of one kind on a page, so the links stay varied.
const PER_KIND = { product: 3, guide: 3, capacity: 1, industry: 1, type: 1, tool: 1, home: 1, brand: 1, category: 4 };

const MASK = /\[[^\]]*\]\([^)]*\)|`[^`]*`|\*\*|__|<\/?u>|https?:\/\/\S+/g;

function linkText(text, target, avoid = []) {
  let masked = text.replace(MASK, m => '\u0000'.repeat(m.length));
  for (const a of avoid) if (a) masked = masked.replace(new RegExp(esc(a), 'gi'), m => '\u0000'.repeat(m.length));
  let best = null;
  for (const phrase of [...target.phrases].sort((a, b) => b.length - a.length)) {
    const re = new RegExp('(^|[^\\p{L}\\p{N}-])(' + esc(phrase) + ')(?=$|[^\\p{L}\\p{N}-])', target.caseSensitive ? 'u' : 'iu');
    const m = re.exec(masked);
    if (m && (!best || m.index + m[1].length < best.index)) best = { index: m.index + m[1].length, length: m[2].length };
    if (best) break; // the longest phrase that matches is the clearest link text
  }
  if (!best) return null;
  const anchor = text.slice(best.index, best.index + best.length);
  return { size: anchor.length, text: text.slice(0, best.index) + '[' + anchor + '](' + target.href + ')' + text.slice(best.index + best.length) };
}

/**
 * Add automatic links to rich-text blocks (from richBlocks). Returns new blocks.
 * options: max (hard cap), exclude (hrefs never linked: the page itself, its own category, etc.),
 * avoid (text never used as an anchor, such as the page's own product name).
 */
export function autoLink(blocks, targets, { max = 6, exclude = [], avoid = [] } = {}) {
  if (!Array.isArray(blocks) || !targets?.length) return blocks;
  const textOf = b => b.text ?? [...(b.items || []), ...(b.rows || []).flat()].join('\n');
  const words = blocks.reduce((n, b) => n + String(textOf(b)).split(/\s+/).filter(Boolean).length, 0);
  let budget = Math.min(max, Math.max(1, Math.floor(words / 110) + 1));
  const skip = new Set(exclude.map(h => String(h).replace(/\/?$/, '/')));
  // A target already linked by hand in the body counts as used.
  const body = blocks.map(textOf).join('\n');
  for (const t of targets) if (body.includes('](' + t.href + ')') || body.includes('](' + t.href.replace(/\/$/, '') + ')')) skip.add(t.href);
  const pool = targets.filter(t => !skip.has(t.href));
  const kinds = {};
  const linkOne = text => {
    if (budget <= 0 || !text || /\]\(\//.test(text)) return text; // one link per paragraph or item
    let pick = null;
    for (const t of pool) {
      if (skip.has(t.href) || (kinds[t.kind] || 0) >= (PER_KIND[t.kind] ?? 3)) continue;
      const out = linkText(text, t, avoid);
      if (out && (!pick || out.size > pick.out.size)) pick = { t, out };
    }
    if (!pick) return text;
    skip.add(pick.t.href); kinds[pick.t.kind] = (kinds[pick.t.kind] || 0) + 1; budget--;
    return pick.out.text;
  };
  return blocks.map(b => {
    if (budget <= 0) return b;
    if (b.kind === 'p') return { ...b, text: linkOne(b.text) };
    if (b.kind === 'ul' || b.kind === 'ol') return { ...b, items: b.items.map(linkOne) };
    // Table body cells can carry a link (one per cell); header cells are labels and stay plain.
    if (b.kind === 'table') return { ...b, rows: b.rows.map(r => r.map(linkOne)) };
    return b;
  });
}
