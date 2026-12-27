import type {RichBlock} from '../components/RichText';
type Named={slug:string;name:string};
export type LinkTarget={href:string;phrases:string[];kind:'category'|'brand'|'tool'|'guide'|'product'|'type'|'capacity'|'industry'|'home';caseSensitive?:boolean};
export function guidePhrases(g:{title:string;tags?:string[]|null}):string[];
export function productPhrases(p:{name:string}):string[];
export function linkTargets(input:{categories?:Named[];brands?:Named[];products?:Named[];guides?:{href:string;title:string;tags?:string[]|null}[];capacities?:{slug:string;label:string}[];types?:(Named&{h1:string})[];industries?:Named[]}):LinkTarget[];
export function autoLink(blocks:RichBlock[],targets:LinkTarget[],options?:{max?:number;exclude?:string[];avoid?:string[]}):RichBlock[];
