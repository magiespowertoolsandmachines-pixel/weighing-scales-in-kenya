import {PageHead} from '../../components/PageHead';import {Compare} from '../../components/SavedLists';import {loadProducts} from '../../lib/store.mjs';import {lite} from '../../lib/scales';
export const revalidate=60;export const metadata={title:'Compare scales',robots:{index:false,follow:true}};
export default async function P(){return <><PageHead trail={[['Home','/'],['Compare']]} title="Compare scales" intro="See up to four scales side by side."/><Compare products={(await loadProducts()).map(lite)}/></>}
