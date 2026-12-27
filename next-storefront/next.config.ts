import type {NextConfig} from 'next';import {mergedRedirects} from './lib/merged.mjs';
const config:NextConfig={...(process.env.MAGIES_CONTAINER_BUILD==='1'?{output:'standalone',outputFileTracingRoot:process.cwd()}:{}),poweredByHeader:false,compress:true,trailingSlash:true,images:{remotePatterns:[{protocol:'https',hostname:'ufubyejxybgjfoifqqfz.supabase.co',pathname:'/storage/v1/object/public/product-images/**',search:''}],formats:['image/webp'],minimumCacheTTL:2678400,deviceSizes:[640,828,1080,1280,1920],imageSizes:[160,240,320,400],qualities:[75,85],dangerouslyAllowSVG:false,maximumRedirects:0},async redirects(){return [
// One canonical host: the bare domain answers with a 301 to www.
{source:'/:file(.+\\.[a-z0-9]+)',has:[{type:'host',value:'weighingscaleskenya.co.ke'}],destination:'https://www.weighingscaleskenya.co.ke/:file',statusCode:301},{source:'/:path+',has:[{type:'host',value:'weighingscaleskenya.co.ke'}],destination:'https://www.weighingscaleskenya.co.ke/:path+/',statusCode:301},{source:'/',has:[{type:'host',value:'weighingscaleskenya.co.ke'}],destination:'https://www.weighingscaleskenya.co.ke/',statusCode:301},
...mergedRedirects(),
{source:'/quote',destination:'/request-a-quote/',statusCode:301},{source:'/buying-guide',destination:'/knowledge-centre/',statusCode:301},{source:'/returns-warranty',destination:'/returns-refunds/',statusCode:301},
{source:'/llm.txt',destination:'/llms.txt',statusCode:301},{source:'/google-merchant.xml',destination:'/feeds/google-merchant.xml',statusCode:301},{source:'/:path*/page/1',destination:'/:path*/',statusCode:301}]},async headers(){const base=[{key:'Referrer-Policy',value:'strict-origin-when-cross-origin'},{key:'X-Content-Type-Options',value:'nosniff'},{key:'X-Frame-Options',value:'SAMEORIGIN'},{key:'Strict-Transport-Security',value:'max-age=31536000'}];const noindex={key:'X-Robots-Tag',value:'noindex, nofollow'};return [
  {source:'/:path*',headers:process.env.SEO_NOINDEX==='1'?[...base,noindex]:base},
  // Private areas are never indexed (they also need a login).
  {source:'/admin',headers:[noindex]},{source:'/admin/:path*',headers:[noindex]},{source:'/account/:path*',headers:[noindex]},{source:'/wishlist',headers:[noindex]},{source:'/compare',headers:[noindex]},{source:'/maintenance/:path*',headers:[noindex]},{source:'/checkout/:path*',headers:[noindex]},
  {source:'/brand/:file*',headers:[{key:'Cache-Control',value:'public, max-age=2592000, stale-while-revalidate=86400'}]},
  {source:'/:file(favicon.*|apple-touch-icon.png|site.webmanifest)',headers:[{key:'Cache-Control',value:'public, max-age=604800'}]},
  {source:'/guides/:file*',headers:[{key:'Cache-Control',value:'public, max-age=2592000, stale-while-revalidate=86400'}]},
  {source:'/catalogue/:file*',headers:[{key:'Cache-Control',value:'public, max-age=2592000, stale-while-revalidate=86400'}]}
]}};
export default config;
