export const storeContact:{readonly phone:string;readonly phoneHref:string;readonly whatsapp:string;readonly whatsappNumber:string;readonly address:string;readonly mapUrl:string;readonly hours:string;readonly email:string;readonly emailHref:string};
export const storePromises:readonly {title:string;text:string;icon:string}[];
export function whatsappLink(message?:string):string;
export function priceLabel(amount:number):string;
export function productWhatsappLink(product:{name:string;price:number;salePrice?:number|null;slug?:string;variantLabel?:string},qty?:number):string;
