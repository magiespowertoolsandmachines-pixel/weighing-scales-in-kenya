// General questions shown on the home page and the questions page. Every answer follows the published policies.
const ksh=(n:number)=>'KSh '+n.toLocaleString('en-KE');
export const faqs=(prices:number[]):[string,string][]=>[
  ['Which weighing scale is right for me?','Start with your heaviest load, then add about a quarter for safety. Counter scales suit shops, platform scales suit sacks, and hook scales suit loads you can lift. The Scale Finder on this site does the matching for you.'],
  ['How much is a weighing scale in Kenya?','It depends on the type and capacity.'+(prices.length?` Prices on this site run from ${ksh(Math.min(...prices))} to ${ksh(Math.max(...prices))}.`:'')+' Open any product to see its price today.'],
  ['What types of weighing scales are there?','The common types are price computing, platform, floor, crane, hanging, kitchen, pocket and body weight scales. Each works with numbers on a screen or with a dial.'],
  ['How do I check whether a weighing scale is accurate?','Put it on a hard, level surface and let it settle at zero. Weigh an item whose weight you know three times. The readings should match each other and the known weight.'],
  ['Is a digital or mechanical scale better for a small business?','Digital suits most shops, because it can work out the price and show the total. A mechanical scale is a good backup where there is no power.'],
  ['Where can I buy a weighing scale in Nairobi?','Visit us at Shop 1, Spiral Heights Towers Guest House, River Road, or order here for delivery to any county.'],
  ['Is the price on the website the price I pay?','Yes, for the scale itself. Courier delivery outside Nairobi CBD is extra, and we confirm that fee before we send your order.'],
  ['Do you deliver outside Nairobi?','Yes. We send orders to every county by G4S courier, usually in 1 to 3 working days. You pay the courier fee, which starts from KSh 1,000. We confirm it before we dispatch.'],
  ['Is delivery free in Nairobi?','Delivery is free within Nairobi CBD. For the rest of Nairobi we use Bolt or Uber, and you pay that fee.'],
  ['How can I pay?','Pay with M-Pesa or card at checkout, handled by Paystack. You can also order on WhatsApp and pay when we confirm, or pay when you collect at the shop.'],
  ['Must a business scale be verified?','Yes, if you use it to buy or sell by weight. The Weights and Measures Act requires trade scales to be verified and stamped. Ask us about the stamp before you buy.'],
  ['Can I test a scale before I buy?','Yes. Visit us at Shop 1, Spiral Heights Towers Guest House, River Road, Nairobi. We are open Monday to Saturday, 8am to 5pm.'],
  ['What if my scale arrives damaged?','Tell us within 7 days with a photo or short video. We check it, then repair it, replace it or refund you.']];
export const faqLd=(rows:[string,string][])=>({'@context':'https://schema.org','@type':'FAQPage',mainEntity:rows.map(([q,a])=>({'@type':'Question',name:q,acceptedAnswer:{'@type':'Answer',text:a}}))});
