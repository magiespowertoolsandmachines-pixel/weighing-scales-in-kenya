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
// Shown only on the questions page: services, and honest answers about scales we do not sell.
export const moreFaqs:[string,string][]=[
  ['Which scales do you not sell?','We do not list smart body scales, baby scales, medical column scales, laboratory balances, livestock crates or truck weighbridges. Tell us what you need to weigh and we will say honestly if one of our scales suits it.'],
  ['Can I rent a weighing scale for a short project or stock audit?','We sell scales and do not list any for hire. Send us your dates, the capacity you need and the place on WhatsApp, and we will tell you what is possible.'],
  ['Do you sell waterproof scales for a butchery or fish market?','None of our scales is listed as waterproof. For a place that is washed down with water, ask a supplier for a scale rated IP65 or higher. With ours, keep the scale dry and wipe it after work.'],
  ['Do you have solar-powered scales?','We do not list one. Dial scales need no power at all. A rechargeable scale can also charge from a solar system, as long as its inverter gives normal 240V mains power.'],
  ['Can a weighing scale connect to stock or till software?','Only if it has a data output such as RS232, USB or Bluetooth, and your software supports that model. Ask your till or stock software supplier for a list of scales that work, then send it to us. We do not sell the software.'],
  ['Do you install and service industrial scales?','Ask us before you order a floor scale, so we can talk about delivery, setting it up and what your floor needs. For a repair, send the model and a short video on WhatsApp first.'],
  ['What is the HS code for weighing scales?','Weighing machines fall under HS heading 8423. Fine laboratory balances fall under 9016. Your clearing agent can confirm the full code and the duty.']];
export const faqLd=(rows:[string,string][])=>({'@context':'https://schema.org','@type':'FAQPage',mainEntity:rows.map(([q,a])=>({'@type':'Question',name:q,acceptedAnswer:{'@type':'Answer',text:a}}))});
