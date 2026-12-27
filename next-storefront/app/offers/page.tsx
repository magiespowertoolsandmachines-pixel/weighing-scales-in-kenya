import {SpecialPage,specialMeta} from '../../components/Listings';
export const revalidate=60;export const generateMetadata=()=>specialMeta('offers',1);
export default function P(){return <SpecialPage k="offers" page={1}/>}
