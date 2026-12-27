import {PageHead} from '../../components/PageHead';import {Wishlist} from '../../components/SavedLists';import {loadProducts} from '../../lib/store.mjs';import {lite} from '../../lib/scales';
export const revalidate=60;export const metadata={title:'Wishlist',robots:{index:false,follow:true}};
export default async function P(){return <><PageHead trail={[['Home','/'],['Wishlist']]} title="Your wishlist" intro="Saved on this device only."/><Wishlist products={(await loadProducts()).map(lite)}/></>}
