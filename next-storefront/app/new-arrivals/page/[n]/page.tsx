import {SpecialPage,specialMeta,pageParam} from '../../../../components/Listings';
export const revalidate=60;export const dynamicParams=true;export function generateStaticParams(){return []}
type Props={params:Promise<{n:string}>};
export async function generateMetadata({params}:Props){return specialMeta('new-arrivals',pageParam((await params).n))}
export default async function P({params}:Props){return <SpecialPage k="new-arrivals" page={pageParam((await params).n)}/>}
