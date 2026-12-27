import type {LinkTarget} from './autolink.mjs';import type {Page} from './content.mjs';
export function loadLinkTargets():Promise<LinkTarget[]>;
export function loadGuides():Promise<Page[]>;
export function pickGuides(text:string,guides:Page[],n?:number):Page[];
