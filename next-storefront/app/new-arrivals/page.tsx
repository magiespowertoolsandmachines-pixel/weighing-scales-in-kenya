import {SpecialPage,specialMeta} from '../../components/Listings';
export const revalidate=60;export const generateMetadata=()=>specialMeta('new-arrivals',1);
export default function P(){return <SpecialPage k="new-arrivals" page={1}/>}
