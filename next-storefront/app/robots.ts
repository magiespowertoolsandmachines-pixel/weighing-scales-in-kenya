import type {MetadataRoute} from 'next';import {SITE,INDEXABLE} from '../lib/seo.mjs';
// Public catalogue and content are crawlable; private, internal-search and admin areas are not.
export default function robots():MetadataRoute.Robots{
  if(!INDEXABLE)return {rules:{userAgent:'*',disallow:'/'}};
  const closed=['/admin','/admin/','/account/','/search/','/maintenance/','/api/','/checkout/'];
  // AI search and assistant crawlers are named so it is clear that they are welcome. The private areas stay closed to everyone.
  const ai=['OAI-SearchBot','ChatGPT-User','GPTBot','ClaudeBot','Claude-SearchBot','Claude-User','PerplexityBot','Perplexity-User','Google-Extended','Applebot','Applebot-Extended','Bingbot','Amazonbot','DuckAssistBot','Meta-ExternalAgent','Meta-ExternalFetcher','MistralAI-User','cohere-ai','CCBot'];
  return {rules:[{userAgent:'*',allow:'/',disallow:closed},{userAgent:ai,allow:'/',disallow:closed}],sitemap:SITE+'/sitemap.xml'};
}
