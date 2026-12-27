import {CategoryPage,categoryMeta} from '../../../components/Listings';
export const revalidate=60;export const dynamicParams=true;export function generateStaticParams(){return []}
type Props={params:Promise<{slug:string}>};
export async function generateMetadata({params}:Props){return categoryMeta((await params).slug,1)}
export default async function P({params}:Props){return <CategoryPage slug={(await params).slug} page={1}/>}
