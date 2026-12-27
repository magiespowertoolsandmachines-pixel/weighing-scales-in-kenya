process.env.GOOGLE_MERCHANT_ID='1234567890';
import test from 'node:test';import assert from 'node:assert/strict';
const {customerReviewsOptIn,estimatedDeliveryDate,optInScript}=await import('../lib/customer-reviews.mjs');
test('delivery date skips Sundays and uses Nairobi time',()=>{
  assert.equal(estimatedDeliveryDate('2026-12-10T08:00:00Z',3),'2026-12-14');   // Thu + 3 working days (Sun skipped) = Mon
  assert.equal(estimatedDeliveryDate('2026-12-12T22:30:00Z',1),'2026-12-14');   // Sun 01:30 Nairobi + 1 = Mon
  assert.equal(estimatedDeliveryDate('2026-12-11T10:00:00Z',1),'2026-12-12');   // Fri + 1 = Sat
});
test('opt-in needs a real customer email',()=>{
  assert.equal(customerReviewsOptIn({reference:'WSK-261210-ABC123',email:'0712345678@customers.weighingscaleskenya.co.ke'}),null);
  assert.equal(customerReviewsOptIn({reference:'WSK-261210-ABC123',email:''}),null);
  const s=customerReviewsOptIn({reference:'WSK-261210-ABC123',email:' Jane@Example.com',paidAt:'2026-12-10T08:00:00Z',deliveryMethod:'pickup'});
  assert.deepEqual(s,{merchant_id:1234567890,order_id:'WSK-261210-ABC123',email:'jane@example.com',delivery_country:'KE',estimated_delivery_date:'2026-12-11'});
});
test('script is safe to inline',()=>{
  const js=optInScript({merchant_id:1,order_id:'</script><b>',email:'a@b.co',delivery_country:'KE',estimated_delivery_date:'2026-12-11'});
  assert.ok(!js.includes('</script>'));assert.ok(js.includes("gapi.load('surveyoptin'"));
});
