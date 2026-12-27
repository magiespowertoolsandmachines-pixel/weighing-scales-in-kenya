// Owner-confirmed contact details and service promises (December 2026). Safe to import in browser code.
export const storeContact=Object.freeze({
  phone:'+254 728 901605',phoneHref:'tel:+254728901605',
  whatsapp:'+254 728 901605',whatsappNumber:'254728901605',
  address:'Shop 1, Spiral Heights Towers Guest House, River Road, Nairobi, Kenya',mapUrl:'https://maps.app.goo.gl/B4vD6HB29evFLz2x5',hours:'Mon to Sat, 8am to 5pm',
  email:'notifications@weighingscaleskenya.co.ke',emailHref:'mailto:notifications@weighingscaleskenya.co.ke'
});
export const storePromises=Object.freeze([
  {title:'Delivery across Kenya',text:'Free in Nairobi CBD. G4S courier to every county',icon:'truck'},
  {title:'Secure payment',text:'M-Pesa or card, handled by Paystack',icon:'secure'},
  {title:'Help choosing',text:'Tell us what you weigh and we suggest a scale',icon:'chat'},
  {title:'A real shop',text:'Come and test a scale on River Road, Nairobi',icon:'pin'}
]);
export function whatsappLink(message='Hello Weighing Scales Kenya, I would like to make an enquiry.'){return 'https://wa.me/'+storeContact.whatsappNumber+'?text='+encodeURIComponent(message)}
export function priceLabel(amount){return Number(amount)>0?'KSh '+Number(amount).toLocaleString('en-KE',{maximumFractionDigits:0}):''}
export function productWhatsappLink(product,qty=1){const price=product.salePrice??product.price;return whatsappLink('Hello Weighing Scales Kenya, I would like to order:\n'+product.name+(product.variantLabel?' ('+product.variantLabel+')':'')+'\nQuantity: '+qty+(priceLabel(price)?'\nPrice: '+priceLabel(price):'')+(product.slug?'\nhttps://www.weighingscaleskenya.co.ke/product/'+product.slug+'/':''))}
