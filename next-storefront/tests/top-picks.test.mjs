import test from 'node:test';import assert from 'node:assert/strict';import {TOP_PICKS,byPick,guidePicks} from '../lib/top-picks.mjs';
const p=(slug,o={})=>({slug,image:'/x.webp',...o});
test('top picks lead, and a real best seller goes ahead of them',()=>{assert.equal(new Set(TOP_PICKS).size,TOP_PICKS.length);
  assert.deepEqual(byPick([p('z'),p('f',{featured:true}),p(TOP_PICKS[2]),p('b',{bestSeller:true}),p(TOP_PICKS[0])]).map(x=>x.slug),['b',TOP_PICKS[0],TOP_PICKS[2],'f','z'])});
test('a guide shows one scale from each category before a second from any',()=>{assert.deepEqual(guidePicks([[p('a1'),p(TOP_PICKS[0])],[p('b1'),p('b2')],[p('c1',{image:null})]],3).map(x=>x.slug),[TOP_PICKS[0],'b1','a1'])});
