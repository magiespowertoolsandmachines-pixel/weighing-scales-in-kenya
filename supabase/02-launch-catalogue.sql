-- Launch catalogue. Facts come from the shop photos, box labels and WhatsApp captions. Price 0 shows as "Call for price".
begin;
insert into categories(name,slug,description,meta_title,meta_description) values('Price Computing Scales','price-computing-scales','Price computing scales show the weight, the unit price and the total to pay at the same time. They suit butcheries, groceries, cereal shops and market stalls that sell by the kilo. Pick a flat model for a small counter, or a pole display so your customer can see the price too.','Price Computing Scales in Kenya: 30kg and 40kg Prices','Compare digital price computing scales in Kenya for butcheries, groceries and shops. See 30kg and 40kg models, flat or pole display, with clear KSh prices.');
insert into categories(name,slug,description,meta_title,meta_description) values('Platform Scales','platform-scales','Platform scales weigh sacks, crates and cartons from the floor. Our 300kg and 600kg models have a steel plate and a price computing display. Choose guard rails to keep loads steady, or a wireless model if you move the scale between sites.','Platform Scales in Kenya: 300kg and 600kg Prices','Shop 300kg and 600kg platform weighing scales in Kenya. Steel plates, price computing displays, guard rails and wireless models for stores and farms.');
insert into categories(name,slug,description,meta_title,meta_description) values('Floor Scales','floor-scales','Floor scales are low, wide steel platforms for pallets, drums and bulk sacks. Each one weighs up to 1 tonne and reads out on a separate digital indicator. Choose the platform size that fits your widest load.','1 Tonne Floor Scales in Kenya: Prices and Sizes','1 tonne digital floor scales in Kenya with chequer plate platforms from 1m x 1m to 1.5m x 1.5m. For warehouses, scrap yards, mills and produce stores.');
insert into categories(name,slug,description,meta_title,meta_description) values('Crane Scales','crane-scales','Crane scales hang from a hoist, beam or strong hook and weigh the load below. They are a neat way to weigh sacks, scrap, meat and farm produce where floor space is short. Always use a scale rated above your heaviest lift.','Digital Crane Scales in Kenya: 200kg to 500kg Prices','Digital crane and hook scales in Kenya from 200kg to 500kg. Compare prices for weighing sacks, scrap metal, meat and farm produce from a hoist or beam.');
insert into categories(name,slug,description,meta_title,meta_description) values('Hanging Scales','hanging-scales','Hanging scales are light, simple and easy to carry. Use a small digital hook scale for luggage and parcels, or a dial spring scale for sacks in places with no power.','Hanging Weighing Scales in Kenya: Dial and Digital','Hanging weighing scales in Kenya for markets, farms and luggage. Compare dial spring scales up to 200kg and pocket digital hook scales up to 50kg.');
insert into categories(name,slug,description,meta_title,meta_description) values('Kitchen Scales','kitchen-scales','Kitchen scales help you follow recipes and control portions. Pick a slim digital scale for baking in 1 gram steps, or a dial scale with a steel bowl that needs no batteries.','Kitchen Weighing Scales in Kenya: Digital and Dial','Kitchen weighing scales in Kenya for baking, cooking and portion control. Compare the digital SF-400 with dial scales of 5kg, 10kg and 20kg.');
insert into categories(name,slug,description,meta_title,meta_description) values('Precision Scales','precision-scales','Precision scales are made for small, light items where every gram counts. This range covers compact balances and pocket scales for jewellery, herbs, spices and small parts.','Precision Weighing Scales in Kenya: Compact and Pocket','Precision and pocket weighing scales in Kenya for jewellery, gold, herbs, spices and small parts. Compare compact digital models and clear KSh prices.');
insert into categories(name,slug,description,meta_title,meta_description) values('Pocket and Jewellery Scales','pocket-scales','Pocket scales fold shut to protect the weighing plate and fit in a drawer or bag. They read small weights for jewellery, gold, beads, herbs and coins, with several units to choose from.','Pocket and Jewellery Scales in Kenya: Prices','Pocket digital scales in Kenya for jewellery, gold, herbs and small parts. Compare Constant 300g and 500g models and the Fuzion BX200, with KSh prices.');
insert into categories(name,slug,description,meta_title,meta_description) values('Body Weight Scales','body-weight-scales','Body weight scales for homes, gyms, schools and offices. Mechanical dial models need no batteries and are ready whenever you step on.','Body Weight Scales in Kenya: Mechanical Dial Models','Mechanical body weight scales in Kenya for homes, gyms and schools. See the Kinlee DT01 dial scale. No batteries needed and delivery across Kenya.');
update categories set parent_id=(select id from categories where slug='precision-scales') where slug='pocket-scales';
insert into brands(name,slug,description,meta_title,meta_description) values('ACS','acs','ACS is a name used on compact price computing scales sold for shops, butcheries and market stalls.','ACS Weighing Scales in Kenya: Models and Prices','Shop ACS weighing scales in Kenya. ACS is a name used on compact price computing scales sold for shops, butcheries and market stalls. Clear prices in KSh, delivery across Kenya and WhatsApp support.');
insert into brands(name,slug,description,meta_title,meta_description) values('Constant','constant','Constant makes digital scales, from pocket scales for jewellery to counter scales that work out the price.','Constant Weighing Scales in Kenya: Models and Prices','Shop Constant weighing scales in Kenya. Constant makes digital scales, from pocket scales for jewellery to counter scales that work out the price. Clear prices in KSh, delivery across Kenya and WhatsApp support.');
insert into brands(name,slug,description,meta_title,meta_description) values('Hannson','hannson','Hannson is the name on our red and silver dial hanging scales, used in markets, farms and stores.','Hannson Weighing Scales in Kenya: Models and Prices','Shop Hannson weighing scales in Kenya. Hannson is the name on our red and silver dial hanging scales, used in markets, farms and stores. Clear prices in KSh, delivery across Kenya and WhatsApp support.');
insert into brands(name,slug,description,meta_title,meta_description) values('Kinlee','kinlee','Kinlee makes mechanical and digital body weight scales.','Kinlee Weighing Scales in Kenya: Models and Prices','Shop Kinlee weighing scales in Kenya. Kinlee makes mechanical and digital body weight scales. Clear prices in KSh, delivery across Kenya and WhatsApp support.');
insert into brands(name,slug,description,meta_title,meta_description) values('Fuzion','fuzion','Fuzion makes folding digital pocket scales for small, light items.','Fuzion Weighing Scales in Kenya: Models and Prices','Shop Fuzion weighing scales in Kenya. Fuzion makes folding digital pocket scales for small, light items. Clear prices in KSh, delivery across Kenya and WhatsApp support.');
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('ACS 30kg Price Computing Scale with Pole Display','acs-30kg-price-computing-scale-pole-display','WSK-001',(select id from categories where slug='price-computing-scales'),(select id from brands where name='ACS'),'A 30kg digital shop scale with a pole display, so you and your customer both see the weight, unit price and total.
## What it does well
- Weighs up to 30kg
- Works out the total price for you
- Pole display faces the customer
- Keypad for typing the price per kilo
- Flat metal pan that is easy to wipe
## Who it suits
People buy this scale for butcheries, grocery shops, cereal shops and market stalls. It weighs up to 30 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 30kg digital shop scale with a pole display, so you and your customer both see the weight, unit price and total.',5999,1,1,'/catalogue/acs-40-pole.webp','[]'::jsonb,'ACS 30kg Price Computing Scale with Pole Display, product photo','Weighs up to 30kg
Works out the total price for you
Pole display faces the customer
Keypad for typing the price per kilo
Flat metal pan that is easy to wipe','Butcheries
Grocery shops
Cereal shops
Market stalls','{"Maximum capacity": "30 kg", "Scale type": "Price computing scale", "Technology": "Digital", "Price computing": "Yes", "Display": "Front display and pole display", "Shows": "Weight, unit price and total price"}'::jsonb,'','','ACS 30kg Weighing Scale Price in Kenya, Pole Display','A 30kg digital shop scale with a pole display, so you and your customer both see the weight, unit price and total. KSh 5,999. Delivery across Kenya.',null,null,true,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('ACS Flat Price Computing Scale for Shops and Markets','acs-flat-price-computing-scale','WSK-002',(select id from categories where slug='price-computing-scales'),(select id from brands where name='ACS'),'A low, flat digital scale that shows weight, unit price and total. A good fit for small counters and market tables.
## What it does well
- Capacity of 40kg and 5g steps, as printed on the box
- Shows weight, unit price and total price
- Low, flat body for small counters
- Memory keys for prices you use often
## Who it suits
People buy this scale for grocery shops, butcheries, market stalls and cereal shops. It weighs up to 40 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A low, flat digital scale that shows weight, unit price and total. A good fit for small counters and market tables.',2500,1,1,'/catalogue/acs-flat.webp','[]'::jsonb,'ACS Flat Price Computing Scale for Shops and Markets, 40 kg capacity, product photo','Capacity of 40kg and 5g steps, as printed on the box
Shows weight, unit price and total price
Low, flat body for small counters
Memory keys for prices you use often','Grocery shops
Butcheries
Market stalls
Cereal shops','{"Maximum capacity": "40 kg", "Readability": "5 g", "Scale type": "Price computing scale", "Technology": "Digital", "Price computing": "Yes", "Display": "Front display", "Shows": "Weight, unit price and total price"}'::jsonb,'','','ACS Flat Digital Weighing Scale Price in Kenya','A low, flat digital scale that shows weight, unit price and total. A good fit for small counters and market tables. KSh 2,500. Delivery across Kenya.',null,null,true,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('Constant 40kg Flat Price Computing Scale','constant-40kg-flat-price-computing-scale','WSK-003',(select id from categories where slug='price-computing-scales'),(select id from brands where name='Constant'),'A 40kg counter scale from Constant with bright red displays for weight, unit price and total.
## What it does well
- Weighs up to 40kg
- Three clear displays: weight, unit price and sum
- Tare and zero lights
- Seven or more memory keys on the keypad
- Comes with a UK style plug charger
## Who it suits
People buy this scale for butcheries, supermarkets, grocery shops and bakeries. It weighs up to 40 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 40kg counter scale from Constant with bright red displays for weight, unit price and total.',0,1,1,'/catalogue/constant-40kg-flat.webp','[]'::jsonb,'Constant 40kg Flat Price Computing Scale, product photo','Weighs up to 40kg
Three clear displays: weight, unit price and sum
Tare and zero lights
Seven or more memory keys on the keypad
Comes with a UK style plug charger','Butcheries
Supermarkets
Grocery shops
Bakeries','{"Maximum capacity": "40 kg", "Scale type": "Price computing scale", "Technology": "Digital", "Price computing": "Yes", "Display": "Front display", "Units": "kg, lb", "Shows": "Weight, unit price and total price", "In the box": "Scale and plug-in charger"}'::jsonb,'','','Constant 40kg Flat Price Computing Scale Price in Kenya','A 40kg counter scale from Constant with bright red displays for weight, unit price and total. Ask for today''s price. Delivery across Kenya.',null,null,false,true,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('Constant 14192-135E Price Computing Scale, Pole Display','constant-14192-135e-price-computing-scale','WSK-004',(select id from categories where slug='price-computing-scales'),(select id from brands where name='Constant'),'A Constant counter scale with a tall, curved pole display that customers can read easily.
## What it does well
- Tall pole display faces the customer
- Works out the total price for you
- Wide pan for bags and trays
- Comes with a UK style plug charger
## Who it suits
People buy this scale for supermarkets, butcheries, grocery shops and bakeries.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A Constant counter scale with a tall, curved pole display that customers can read easily.',0,1,1,'/catalogue/constant-pole-scale.webp','[]'::jsonb,'Constant 14192-135E Price Computing Scale, Pole Display, product photo','Tall pole display faces the customer
Works out the total price for you
Wide pan for bags and trays
Comes with a UK style plug charger','Supermarkets
Butcheries
Grocery shops
Bakeries','{"Scale type": "Price computing scale", "Technology": "Digital", "Price computing": "Yes", "Display": "Pole display", "Shows": "Weight, unit price and total price", "In the box": "Scale and plug-in charger"}'::jsonb,'14192-135E','14192-135E','Constant 14192-135E Price Computing Scale, Pole Display','A Constant counter scale with a tall, curved pole display that customers can read easily. Ask for today''s price. Delivery across Kenya.',null,null,true,true,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('DT-580 30kg Mini Electronic Price Computing Scale','dt-580-30kg-mini-price-computing-scale','WSK-005',(select id from categories where slug='price-computing-scales'),null,'A compact 30kg price computing scale for small counters, kiosks and mobile sellers.
## What it does well
- Weighs up to 30kg
- Small body that saves counter space
- Number keypad for the price per kilo
- Mode and tare keys
## Who it suits
People buy this scale for kiosks, grocery shops, market stalls and parcels and small stores. It weighs up to 30 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A compact 30kg price computing scale for small counters, kiosks and mobile sellers.',0,1,1,'/catalogue/dt-580.webp','[]'::jsonb,'DT-580 30kg Mini Electronic Price Computing Scale, product photo','Weighs up to 30kg
Small body that saves counter space
Number keypad for the price per kilo
Mode and tare keys','Kiosks
Grocery shops
Market stalls
Parcels and small stores','{"Maximum capacity": "30 kg", "Scale type": "Price computing scale", "Technology": "Digital", "Price computing": "Yes", "Display": "Single front display", "Tare function": "Yes"}'::jsonb,'DT-580','','DT-580 30kg Mini Electronic Price Computing Scale','A compact 30kg price computing scale for small counters, kiosks and mobile sellers. Ask for today''s price. Delivery across Kenya.',null,null,false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('300kg Platform Scale, Small Base with Guard Rails','300kg-platform-scale-small-base-with-guards','WSK-006',(select id from categories where slug='platform-scales'),null,'A 300kg price computing platform scale with a guard rail that keeps sacks and crates away from the display pole.
## What it does well
- Weighs up to 300kg
- Guard rail protects the display pole
- Steel chequer plate helps stop loads slipping
- Shows weight, unit price and total price
- Compact base for shops with little floor space
## Who it suits
People buy this scale for cereal and produce stores, hardware shops, farm stores and scrap dealers. It weighs up to 300 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 300kg price computing platform scale with a guard rail that keeps sacks and crates away from the display pole.',8000,1,1,'/catalogue/platform-300kg-guard.webp','[]'::jsonb,'300kg Platform Scale, Small Base with Guard Rails, product photo','Weighs up to 300kg
Guard rail protects the display pole
Steel chequer plate helps stop loads slipping
Shows weight, unit price and total price
Compact base for shops with little floor space','Cereal and produce stores
Hardware shops
Farm stores
Scrap dealers','{"Maximum capacity": "300 kg", "Scale type": "Price computing platform scale", "Technology": "Digital", "Price computing": "Yes", "Guard rails": "Yes", "Platform": "Steel chequer plate, small base", "Shows": "Weight, unit price and total price", "In the box": "Scale and plug-in charger"}'::jsonb,'','','300kg Weighing Scale Price in Kenya, With Guards','A 300kg price computing platform scale with a guard rail that keeps sacks and crates away from the display pole. KSh 8,000. Delivery across Kenya.','300kg small base platform scale','With guard rails',true,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('300kg Platform Scale, Small Base without Guard Rails','300kg-platform-scale-small-base','WSK-007',(select id from categories where slug='platform-scales'),null,'A 300kg price computing platform scale with an open base, so wide loads can sit across the plate.
## What it does well
- Weighs up to 300kg
- Open base for wide loads
- Steel chequer plate
- Shows weight, unit price and total price
## Who it suits
People buy this scale for cereal and produce stores, hardware shops, farm stores and warehouses. It weighs up to 300 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 300kg price computing platform scale with an open base, so wide loads can sit across the plate.',0,1,1,'/catalogue/platform-300kg.webp','[]'::jsonb,'300kg Platform Scale, Small Base without Guard Rails, product photo','Weighs up to 300kg
Open base for wide loads
Steel chequer plate
Shows weight, unit price and total price','Cereal and produce stores
Hardware shops
Farm stores
Warehouses','{"Maximum capacity": "300 kg", "Scale type": "Price computing platform scale", "Technology": "Digital", "Price computing": "Yes", "Guard rails": "No", "Platform": "Steel chequer plate, small base", "Shows": "Weight, unit price and total price"}'::jsonb,'','','300kg Platform Scale, Small Base without Guard Rails','A 300kg price computing platform scale with an open base, so wide loads can sit across the plate. Ask for today''s price. Delivery across Kenya.','300kg small base platform scale','No guard rails',false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('600kg Price Computing Platform Scale on Wheels','600kg-platform-weighing-scale','WSK-008',(select id from categories where slug='platform-scales'),null,'A heavy duty 600kg platform scale with a steel plate, guard rails and wheels for moving it around the store.
## What it does well
- Weighs up to 600kg
- Wheels and handle for moving
- Guard rails protect the display pole
- Shows weight, unit price and total price
- Large steel chequer plate
## Who it suits
People buy this scale for wholesale stores, hardware shops, millers, warehouses and scrap dealers. It weighs up to 600 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A heavy duty 600kg platform scale with a steel plate, guard rails and wheels for moving it around the store.',14500,1,1,'/catalogue/platform-600kg.webp','[]'::jsonb,'600kg Price Computing Platform Scale on Wheels, product photo','Weighs up to 600kg
Wheels and handle for moving
Guard rails protect the display pole
Shows weight, unit price and total price
Large steel chequer plate','Wholesale stores
Hardware shops
Millers
Warehouses
Scrap dealers','{"Maximum capacity": "600 kg", "Scale type": "Price computing platform scale", "Technology": "Digital", "Price computing": "Yes", "Guard rails": "Yes", "Platform": "Steel chequer plate", "Shows": "Weight, unit price and total price", "In the box": "Scale and plug-in charger"}'::jsonb,'','','600kg Platform Weighing Scale Price in Kenya','A heavy duty 600kg platform scale with a steel plate, guard rails and wheels for moving it around the store. KSh 14,500. Delivery across Kenya.',null,null,true,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('300kg Wireless Platform Scale with Separate Display','300kg-wireless-platform-scale','WSK-009',(select id from categories where slug='platform-scales'),null,'A 300kg platform scale with no pole. The display is separate and connects without a cable, so the scale packs flat.
## What it does well
- Weighs up to 300kg
- Wireless display you can hold or place on a table
- No pole, so large items fit on the plate
- Side handle for lifting and moving
- Carry bag for the display
## Who it suits
People buy this scale for mobile produce buyers, farms, warehouses and transport and parcels. It weighs up to 300 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 300kg platform scale with no pole. The display is separate and connects without a cable, so the scale packs flat.',0,1,1,'/catalogue/wireless-platform.webp','[]'::jsonb,'300kg Wireless Platform Scale with Separate Display, product photo','Weighs up to 300kg
Wireless display you can hold or place on a table
No pole, so large items fit on the plate
Side handle for lifting and moving
Carry bag for the display','Mobile produce buyers
Farms
Warehouses
Transport and parcels','{"Maximum capacity": "300 kg", "Scale type": "Wireless platform scale", "Technology": "Digital", "Price computing": "Yes", "Display": "Separate wireless display", "Platform": "Steel chequer plate", "In the box": "Platform, wireless display, carry bag and two chargers, as shown"}'::jsonb,'','','300kg Wireless Platform Scale with Separate Display','A 300kg platform scale with no pole. The display is separate and connects without a cable, so the scale packs flat. Ask for today''s price. Delivery across Kenya.','Wireless platform scale','300 kg',true,true,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('600kg Wireless Platform Scale with Separate Display','600kg-wireless-platform-scale','WSK-010',(select id from categories where slug='platform-scales'),null,'A 600kg platform scale with no pole. The display is separate and connects without a cable, so the scale packs flat.
## What it does well
- Weighs up to 600kg
- Wireless display you can hold or place on a table
- No pole, so large items fit on the plate
- Side handle for lifting and moving
- Carry bag for the display
## Who it suits
People buy this scale for mobile produce buyers, farms, warehouses and transport and parcels. It weighs up to 600 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 600kg platform scale with no pole. The display is separate and connects without a cable, so the scale packs flat.',0,1,1,'/catalogue/wireless-platform.webp','[]'::jsonb,'600kg Wireless Platform Scale with Separate Display, product photo','Weighs up to 600kg
Wireless display you can hold or place on a table
No pole, so large items fit on the plate
Side handle for lifting and moving
Carry bag for the display','Mobile produce buyers
Farms
Warehouses
Transport and parcels','{"Maximum capacity": "600 kg", "Scale type": "Wireless platform scale", "Technology": "Digital", "Price computing": "Yes", "Display": "Separate wireless display", "Platform": "Steel chequer plate", "In the box": "Platform, wireless display, carry bag and two chargers, as shown"}'::jsonb,'','','600kg Wireless Platform Scale with Separate Display','A 600kg platform scale with no pole. The display is separate and connects without a cable, so the scale packs flat. Ask for today''s price. Delivery across Kenya.','Wireless platform scale','600 kg',false,true,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('1 Tonne Digital Floor Scale, 1m x 1m Platform','1-tonne-floor-scale-1mx1m','WSK-011',(select id from categories where slug='floor-scales'),null,'A 1 tonne floor scale with a 1m x 1m chequer plate platform and a separate digital indicator.
## What it does well
- Weighs up to 1,000kg
- 1m x 1m platform
- Low steel deck for pallets and drums
- Separate indicator you can place at eye level
## Who it suits
People buy this scale for warehouses, scrap yards, millers and produce stores and factories. It weighs up to 1,000 kg (1 tonne), so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 1 tonne floor scale with a 1m x 1m chequer plate platform and a separate digital indicator.',30000,1,1,'/catalogue/floor-scale-1-tonne.webp','[]'::jsonb,'1 Tonne Digital Floor Scale, 1m x 1m Platform, 1,000 kg (1 tonne) capacity, product photo','Weighs up to 1,000kg
1m x 1m platform
Low steel deck for pallets and drums
Separate indicator you can place at eye level','Warehouses
Scrap yards
Millers and produce stores
Factories','{"Maximum capacity": "1,000 kg (1 tonne)", "Scale type": "Floor scale", "Technology": "Digital", "Platform size": "1m x 1m", "Platform": "Steel chequer plate", "Display": "Separate digital indicator with green backlight"}'::jsonb,'','','1 Tonne Floor Scale 1m x 1m Price in Kenya','A 1 tonne floor scale with a 1m x 1m chequer plate platform and a separate digital indicator. KSh 30,000. Delivery across Kenya.','1 tonne floor scale','1m x 1m',true,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('1 Tonne Digital Floor Scale, 1.2m x 1.2m Platform','1-tonne-floor-scale-1-2mx1-2m','WSK-012',(select id from categories where slug='floor-scales'),null,'A 1 tonne floor scale with a 1.2m x 1.2m chequer plate platform and a separate digital indicator.
## What it does well
- Weighs up to 1,000kg
- 1.2m x 1.2m platform
- Low steel deck for pallets and drums
- Separate indicator you can place at eye level
## Who it suits
People buy this scale for warehouses, scrap yards, millers and produce stores and factories. It weighs up to 1,000 kg (1 tonne), so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 1 tonne floor scale with a 1.2m x 1.2m chequer plate platform and a separate digital indicator.',34000,1,1,'/catalogue/floor-scale-1-tonne.webp','[]'::jsonb,'1 Tonne Digital Floor Scale, 1.2m x 1.2m Platform, 1,000 kg (1 tonne) capacity, product photo','Weighs up to 1,000kg
1.2m x 1.2m platform
Low steel deck for pallets and drums
Separate indicator you can place at eye level','Warehouses
Scrap yards
Millers and produce stores
Factories','{"Maximum capacity": "1,000 kg (1 tonne)", "Scale type": "Floor scale", "Technology": "Digital", "Platform size": "1.2m x 1.2m", "Platform": "Steel chequer plate", "Display": "Separate digital indicator with green backlight"}'::jsonb,'','','1 Tonne Floor Scale 1.2m x 1.2m Price in Kenya','A 1 tonne floor scale with a 1.2m x 1.2m chequer plate platform and a separate digital indicator. KSh 34,000. Delivery across Kenya.','1 tonne floor scale','1.2m x 1.2m',false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('1 Tonne Digital Floor Scale, 1.5m x 1.5m Platform','1-tonne-floor-scale-1-5mx1-5m','WSK-013',(select id from categories where slug='floor-scales'),null,'A 1 tonne floor scale with a 1.5m x 1.5m chequer plate platform and a separate digital indicator.
## What it does well
- Weighs up to 1,000kg
- 1.5m x 1.5m platform
- Low steel deck for pallets and drums
- Separate indicator you can place at eye level
## Who it suits
People buy this scale for warehouses, scrap yards, millers and produce stores and factories. It weighs up to 1,000 kg (1 tonne), so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 1 tonne floor scale with a 1.5m x 1.5m chequer plate platform and a separate digital indicator.',0,1,1,'/catalogue/floor-scale-1-tonne.webp','[]'::jsonb,'1 Tonne Digital Floor Scale, 1.5m x 1.5m Platform, 1,000 kg (1 tonne) capacity, product photo','Weighs up to 1,000kg
1.5m x 1.5m platform
Low steel deck for pallets and drums
Separate indicator you can place at eye level','Warehouses
Scrap yards
Millers and produce stores
Factories','{"Maximum capacity": "1,000 kg (1 tonne)", "Scale type": "Floor scale", "Technology": "Digital", "Platform size": "1.5m x 1.5m", "Platform": "Steel chequer plate", "Display": "Separate digital indicator with green backlight"}'::jsonb,'','','1 Tonne Floor Scale 1.5m x 1.5m Price in Kenya','A 1 tonne floor scale with a 1.5m x 1.5m chequer plate platform and a separate digital indicator. Ask for today''s price. Delivery across Kenya.','1 tonne floor scale','1.5m x 1.5m',false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('200kg Mini Digital Crane Scale with Hook','200kg-mini-digital-crane-scale','WSK-014',(select id from categories where slug='crane-scales'),null,'A small, light hanging scale for loads up to 200kg. Hang it, hook the load and read the weight.
## What it does well
- Weighs up to 200kg in 0.1kg steps
- Strong steel hook and hanging ring
- Small enough to carry in a bag
- Runs on batteries, so no mains power is needed
## Who it suits
People buy this scale for farm produce, butcheries, fish landing sites and luggage and parcels. It weighs up to 200 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A small, light hanging scale for loads up to 200kg. Hang it, hook the load and read the weight.',2000,1,1,'/catalogue/mini-crane-200kg-close.webp','[]'::jsonb,'200kg Mini Digital Crane Scale with Hook, product photo','Weighs up to 200kg in 0.1kg steps
Strong steel hook and hanging ring
Small enough to carry in a bag
Runs on batteries, so no mains power is needed','Farm produce
Butcheries
Fish landing sites
Luggage and parcels','{"Maximum capacity": "200 kg", "Readability": "0.1 kg", "Scale type": "Mini crane scale", "Technology": "Digital", "Power": "2 small batteries, as shown", "Units": "kg, lb"}'::jsonb,'','','200kg Digital Crane Scale Price in Kenya','A small, light hanging scale for loads up to 200kg. Hang it, hook the load and read the weight. KSh 2,000. Delivery across Kenya.',null,null,true,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('300kg Mini Crane Scale OCS-M with Hook and Shackle','300kg-mini-crane-scale-ocs-m','WSK-015',(select id from categories where slug='crane-scales'),null,'A 300kg digital crane scale supplied with a hook, a shackle and a user manual.
## What it does well
- Weighs up to 300kg
- Reads in kg, lb and newtons
- Hook and shackle included
- Battery powered
## Who it suits
People buy this scale for scrap dealers, farm produce, butcheries and workshops. It weighs up to 300 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 300kg digital crane scale supplied with a hook, a shackle and a user manual.',0,1,1,'/catalogue/crane-ocs-m.webp','[]'::jsonb,'300kg Mini Crane Scale OCS-M with Hook and Shackle, product photo','Weighs up to 300kg
Reads in kg, lb and newtons
Hook and shackle included
Battery powered','Scrap dealers
Farm produce
Butcheries
Workshops','{"Maximum capacity": "300 kg", "Scale type": "Digital crane scale", "Technology": "Digital", "Power": "3 batteries, as shown", "Units": "kg, lb, N", "In the box": "Scale, hook, shackle, batteries and manual, as shown"}'::jsonb,'OCS-M','','300kg Mini Crane Scale OCS-M with Hook and Shackle','A 300kg digital crane scale supplied with a hook, a shackle and a user manual. Ask for today''s price. Delivery across Kenya.',null,null,false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('300kg Digital Crane Scale with Backlit Display','300kg-digital-crane-scale-backlit','WSK-016',(select id from categories where slug='crane-scales'),null,'A 300kg crane scale with a large backlit screen and a data lock that holds the reading.
## What it does well
- Weighs up to 300kg
- Large LCD with backlight
- Data lock holds the reading
- Warns you when it is overloaded
- Turns itself off to save power
## Who it suits
People buy this scale for scrap dealers, farm produce, workshops and butcheries. It weighs up to 300 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 300kg crane scale with a large backlit screen and a data lock that holds the reading.',0,1,1,'/catalogue/crane-300kg-black-close.webp','["/catalogue/crane-300kg-black.webp"]'::jsonb,'300kg Digital Crane Scale with Backlit Display, product photo','Weighs up to 300kg
Large LCD with backlight
Data lock holds the reading
Warns you when it is overloaded
Turns itself off to save power','Scrap dealers
Farm produce
Workshops
Butcheries','{"Maximum capacity": "300 kg", "Scale type": "Digital crane scale", "Technology": "Digital", "Display": "Large LCD with backlight", "Power": "Batteries, as shown", "Data lock": "Yes", "Auto power off": "Yes", "Overload warning": "Yes", "In the box": "Scale, hook, shackle and batteries, as shown"}'::jsonb,'','','300kg Crane Scale Price in Kenya, Backlit Display','A 300kg crane scale with a large backlit screen and a data lock that holds the reading. Ask for today''s price. Delivery across Kenya.',null,null,false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('500kg Digital Crane Scale with Safety Hook','500kg-digital-crane-scale','WSK-017',(select id from categories where slug='crane-scales'),null,'A 500kg crane scale with a swivel safety hook and a bright display, supplied with a charger.
## What it does well
- Weighs up to 500kg
- Hook has a safety catch
- Large, bright display
- Data lock holds the reading
- Comes with a charger
## Who it suits
People buy this scale for scrap yards, warehouses, workshops and farm produce. It weighs up to 500 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 500kg crane scale with a swivel safety hook and a bright display, supplied with a charger.',3800,1,1,'/catalogue/crane-500kg.webp','[]'::jsonb,'500kg Digital Crane Scale with Safety Hook, product photo','Weighs up to 500kg
Hook has a safety catch
Large, bright display
Data lock holds the reading
Comes with a charger','Scrap yards
Warehouses
Workshops
Farm produce','{"Maximum capacity": "500 kg", "Scale type": "Digital crane scale", "Technology": "Digital", "Display": "Large backlit display", "Power": "Rechargeable, plug-in charger included", "Data lock": "Yes", "Auto power off": "Yes", "Overload warning": "Yes"}'::jsonb,'','','500kg Weighing Scale Price in Kenya, Crane Type','A 500kg crane scale with a swivel safety hook and a bright display, supplied with a charger. KSh 3,800. Delivery across Kenya.',null,null,true,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('50kg Portable Digital Hanging Scale for Luggage','50kg-portable-digital-hanging-scale','WSK-018',(select id from categories where slug='hanging-scales'),null,'A pocket size digital hook scale for luggage, parcels and small loads up to 50kg.
## What it does well
- Weighs up to 50kg
- 5g steps up to 10kg, then 10g steps
- Tare and unit keys
- Small enough for a pocket or handbag
## Who it suits
People buy this scale for luggage, parcels, market shopping and fishing. It weighs up to 50 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A pocket size digital hook scale for luggage, parcels and small loads up to 50kg.',500,1,1,'/catalogue/portable-hanging-scale-50kg.webp','["/catalogue/portable-hanging-scale-50kg-box.webp"]'::jsonb,'50kg Portable Digital Hanging Scale for Luggage, product photo','Weighs up to 50kg
5g steps up to 10kg, then 10g steps
Tare and unit keys
Small enough for a pocket or handbag','Luggage
Parcels
Market shopping
Fishing','{"Maximum capacity": "50 kg", "Readability": "5 g up to 10 kg, then 10 g", "Scale type": "Digital hanging scale", "Technology": "Digital", "Power": "Batteries, as shown", "Tare function": "Yes"}'::jsonb,'','','50kg Portable Hanging Scale Price in Kenya','A pocket size digital hook scale for luggage, parcels and small loads up to 50kg. KSh 500. Delivery across Kenya.',null,null,true,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('Hannson 100kg Dial Hanging Scale, No Battery Needed','hannson-100kg-dial-hanging-scale','WSK-019',(select id from categories where slug='hanging-scales'),(select id from brands where name='Hannson'),'A 100kg mechanical dial scale for weighing sacks and produce anywhere, with no power or batteries. The photo shows the 200kg model.
## What it does well
- Weighs up to 100kg
- No batteries or mains power needed
- Large round dial that is easy to read
- Steel hook and hanging ring
## Who it suits
People buy this scale for markets, farm produce, coffee and cereal stores and charcoal sellers. It weighs up to 100 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Check that the pointer sits at zero before you weigh. Lower the load gently and never go above the maximum capacity. Wipe the scale dry after use to help stop rust.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 100kg mechanical dial scale for weighing sacks and produce anywhere, with no power or batteries. The photo shows the 200kg model.',1800,1,1,'/catalogue/hannson-dial-scale.webp','[]'::jsonb,'Hannson 100kg Dial Hanging Scale, No Battery Needed, product photo','Weighs up to 100kg
No batteries or mains power needed
Large round dial that is easy to read
Steel hook and hanging ring','Markets
Farm produce
Coffee and cereal stores
Charcoal sellers','{"Maximum capacity": "100 kg", "Scale type": "Dial spring scale", "Technology": "Mechanical", "Power": "None needed", "Display": "Round dial"}'::jsonb,'','','100kg Dial Hanging Scale Price in Kenya, Hannson','A 100kg mechanical dial scale for weighing sacks and produce anywhere, with no power or batteries. The photo shows the 200kg model. KSh 1,800. Delivery across Kenya.','Hannson dial hanging scale','100 kg',true,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('Hannson 150kg Dial Hanging Scale, No Battery Needed','hannson-150kg-dial-hanging-scale','WSK-020',(select id from categories where slug='hanging-scales'),(select id from brands where name='Hannson'),'A 150kg mechanical dial scale for weighing sacks and produce anywhere, with no power or batteries. The photo shows the 200kg model.
## What it does well
- Weighs up to 150kg
- No batteries or mains power needed
- Large round dial that is easy to read
- Steel hook and hanging ring
## Who it suits
People buy this scale for markets, farm produce, coffee and cereal stores and charcoal sellers. It weighs up to 150 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Check that the pointer sits at zero before you weigh. Lower the load gently and never go above the maximum capacity. Wipe the scale dry after use to help stop rust.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 150kg mechanical dial scale for weighing sacks and produce anywhere, with no power or batteries. The photo shows the 200kg model.',0,1,1,'/catalogue/hannson-dial-scale.webp','[]'::jsonb,'Hannson 150kg Dial Hanging Scale, No Battery Needed, product photo','Weighs up to 150kg
No batteries or mains power needed
Large round dial that is easy to read
Steel hook and hanging ring','Markets
Farm produce
Coffee and cereal stores
Charcoal sellers','{"Maximum capacity": "150 kg", "Scale type": "Dial spring scale", "Technology": "Mechanical", "Power": "None needed", "Display": "Round dial"}'::jsonb,'','','150kg Dial Hanging Scale Price in Kenya, Hannson','A 150kg mechanical dial scale for weighing sacks and produce anywhere, with no power or batteries. The photo shows the 200kg model. Ask for today''s price. Delivery a','Hannson dial hanging scale','150 kg',false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('Hannson 200kg Dial Hanging Scale, No Battery Needed','hannson-200kg-dial-hanging-scale','WSK-021',(select id from categories where slug='hanging-scales'),(select id from brands where name='Hannson'),'A 200kg mechanical dial scale for weighing sacks and produce anywhere, with no power or batteries.
## What it does well
- Weighs up to 200kg
- No batteries or mains power needed
- Large round dial that is easy to read
- Steel hook and hanging ring
## Who it suits
People buy this scale for markets, farm produce, coffee and cereal stores and charcoal sellers. It weighs up to 200 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Check that the pointer sits at zero before you weigh. Lower the load gently and never go above the maximum capacity. Wipe the scale dry after use to help stop rust.
## Using it for trade
Scales used for trade in Kenya must be verified and stamped under the Weights and Measures Act. Ask us about the stamp before you buy.','A 200kg mechanical dial scale for weighing sacks and produce anywhere, with no power or batteries.',0,1,1,'/catalogue/hannson-dial-scale.webp','[]'::jsonb,'Hannson 200kg Dial Hanging Scale, No Battery Needed, product photo','Weighs up to 200kg
No batteries or mains power needed
Large round dial that is easy to read
Steel hook and hanging ring','Markets
Farm produce
Coffee and cereal stores
Charcoal sellers','{"Maximum capacity": "200 kg", "Scale type": "Dial spring scale", "Technology": "Mechanical", "Power": "None needed", "Display": "Round dial", "Minimum capacity": "10 kg", "Readability": "1 kg", "Model": "No. 21"}'::jsonb,'','','200kg Dial Hanging Scale Price in Kenya, Hannson','A 200kg mechanical dial scale for weighing sacks and produce anywhere, with no power or batteries. Ask for today''s price. Delivery across Kenya.','Hannson dial hanging scale','200 kg',false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('SF-400 Digital Kitchen Scale 10kg, 1g Steps','sf-400-digital-kitchen-scale','WSK-022',(select id from categories where slug='kitchen-scales'),null,'A slim digital kitchen scale that weighs up to 10kg in 1 gram steps. Great for baking and portions.
## What it does well
- Weighs up to 10kg in 1g steps
- Tare key takes off the weight of the bowl
- Reads in grams and ounces
- Slim body that stores in a drawer
## Who it suits
People buy this scale for home baking, cooking, portion control and small food businesses. It weighs up to 10 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.','A slim digital kitchen scale that weighs up to 10kg in 1 gram steps. Great for baking and portions.',0,1,1,'/catalogue/sf-400-kitchen-scale.webp','[]'::jsonb,'SF-400 Digital Kitchen Scale 10kg, 1g Steps, product photo','Weighs up to 10kg in 1g steps
Tare key takes off the weight of the bowl
Reads in grams and ounces
Slim body that stores in a drawer','Home baking
Cooking
Portion control
Small food businesses','{"Maximum capacity": "10 kg", "Readability": "1 g", "Scale type": "Digital kitchen scale", "Technology": "Digital", "Power": "2 batteries, as shown", "Units": "g, oz", "Tare function": "Yes", "Model": "SF-400"}'::jsonb,'SF-400','','SF-400 Kitchen Weighing Scale Price in Kenya','A slim digital kitchen scale that weighs up to 10kg in 1 gram steps. Great for baking and portions. Ask for today''s price. Delivery across Kenya.',null,null,true,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('5kg Dial Kitchen Scale with Steel Bowl','5kg-dial-kitchen-scale-steel-bowl','WSK-023',(select id from categories where slug='kitchen-scales'),null,'A 5kg analogue kitchen scale with a steel bowl on top and a clear dial. No batteries needed.
## What it does well
- Weighs up to 5kg
- No batteries needed
- Steel bowl for flour, fruit and vegetables
- Clear dial with a red pointer
## Who it suits
People buy this scale for home kitchens, hotels and cafes, bakeries and grocery stalls. It weighs up to 5 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Check that the pointer sits at zero before you weigh. Lower the load gently and never go above the maximum capacity. Wipe the scale dry after use to help stop rust.','A 5kg analogue kitchen scale with a steel bowl on top and a clear dial. No batteries needed.',0,1,1,'/catalogue/analogue-kitchen-scale.webp','[]'::jsonb,'5kg Dial Kitchen Scale with Steel Bowl, product photo','Weighs up to 5kg
No batteries needed
Steel bowl for flour, fruit and vegetables
Clear dial with a red pointer','Home kitchens
Hotels and cafes
Bakeries
Grocery stalls','{"Maximum capacity": "5 kg", "Scale type": "Dial kitchen scale", "Technology": "Mechanical", "Power": "None needed", "Display": "Round dial", "Bowl": "Steel"}'::jsonb,'','','5kg Dial Kitchen Scale with Steel Bowl Price in Kenya','A 5kg analogue kitchen scale with a steel bowl on top and a clear dial. No batteries needed. Ask for today''s price. Delivery across Kenya.','Dial kitchen scale with steel bowl','5 kg',false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('10kg Dial Kitchen Scale with Steel Bowl','10kg-dial-kitchen-scale-steel-bowl','WSK-024',(select id from categories where slug='kitchen-scales'),null,'A 10kg analogue kitchen scale with a steel bowl on top and a clear dial. No batteries needed. The photo shows the range; the dial matches the size you order.
## What it does well
- Weighs up to 10kg
- No batteries needed
- Steel bowl for flour, fruit and vegetables
- Clear dial with a red pointer
## Who it suits
People buy this scale for home kitchens, hotels and cafes, bakeries and grocery stalls. It weighs up to 10 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Check that the pointer sits at zero before you weigh. Lower the load gently and never go above the maximum capacity. Wipe the scale dry after use to help stop rust.','A 10kg analogue kitchen scale with a steel bowl on top and a clear dial. No batteries needed. The photo shows the range; the dial matches the size you order.',0,1,1,'/catalogue/analogue-kitchen-scale.webp','[]'::jsonb,'10kg Dial Kitchen Scale with Steel Bowl, product photo','Weighs up to 10kg
No batteries needed
Steel bowl for flour, fruit and vegetables
Clear dial with a red pointer','Home kitchens
Hotels and cafes
Bakeries
Grocery stalls','{"Maximum capacity": "10 kg", "Scale type": "Dial kitchen scale", "Technology": "Mechanical", "Power": "None needed", "Display": "Round dial", "Bowl": "Steel"}'::jsonb,'','','10kg Dial Kitchen Scale with Steel Bowl Price in Kenya','A 10kg analogue kitchen scale with a steel bowl on top and a clear dial. No batteries needed. The photo shows the range; the dial matches the size you order. Ask for','Dial kitchen scale with steel bowl','10 kg',false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('20kg Dial Kitchen Scale with Steel Bowl','20kg-dial-kitchen-scale-steel-bowl','WSK-025',(select id from categories where slug='kitchen-scales'),null,'A 20kg analogue kitchen scale with a steel bowl on top and a clear dial. No batteries needed. The photo shows the range; the dial matches the size you order.
## What it does well
- Weighs up to 20kg
- No batteries needed
- Steel bowl for flour, fruit and vegetables
- Clear dial with a red pointer
## Who it suits
People buy this scale for home kitchens, hotels and cafes, bakeries and grocery stalls. It weighs up to 20 kg, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Check that the pointer sits at zero before you weigh. Lower the load gently and never go above the maximum capacity. Wipe the scale dry after use to help stop rust.','A 20kg analogue kitchen scale with a steel bowl on top and a clear dial. No batteries needed. The photo shows the range; the dial matches the size you order.',0,1,1,'/catalogue/analogue-kitchen-scale.webp','[]'::jsonb,'20kg Dial Kitchen Scale with Steel Bowl, product photo','Weighs up to 20kg
No batteries needed
Steel bowl for flour, fruit and vegetables
Clear dial with a red pointer','Home kitchens
Hotels and cafes
Bakeries
Grocery stalls','{"Maximum capacity": "20 kg", "Scale type": "Dial kitchen scale", "Technology": "Mechanical", "Power": "None needed", "Display": "Round dial", "Bowl": "Steel"}'::jsonb,'','','20kg Dial Kitchen Scale with Steel Bowl Price in Kenya','A 20kg analogue kitchen scale with a steel bowl on top and a clear dial. No batteries needed. The photo shows the range; the dial matches the size you order. Ask for','Dial kitchen scale with steel bowl','20 kg',false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('DT-610 Electronic Compact Scale with Round Pan','dt-610-electronic-compact-scale','WSK-026',(select id from categories where slug='precision-scales'),null,'A compact digital scale with a small round pan, for light items on a counter or work table.
## What it does well
- Small round pan for light items
- On and off, mode and tare keys
- Compact body that is easy to move
- Clear front display
## Who it suits
People buy this scale for herbs and spices, small parts, craft work and baking.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.','A compact digital scale with a small round pan, for light items on a counter or work table.',0,1,1,'/catalogue/dt-610.webp','[]'::jsonb,'DT-610 Electronic Compact Scale with Round Pan, product photo','Small round pan for light items
On and off, mode and tare keys
Compact body that is easy to move
Clear front display','Herbs and spices
Small parts
Craft work
Baking','{"Scale type": "Compact digital scale", "Technology": "Digital", "Tare function": "Yes", "Pan": "Round metal pan", "Model": "DT-610"}'::jsonb,'DT-610','','DT-610 Electronic Compact Scale with Round Pan','A compact digital scale with a small round pan, for light items on a counter or work table. Ask for today''s price. Delivery across Kenya.',null,null,false,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('Fuzion BX200 Digital Pocket Scale with Flip Cover','fuzion-bx200-digital-pocket-scale','WSK-027',(select id from categories where slug='pocket-scales'),(select id from brands where name='Fuzion'),'A folding pocket scale in a tough red case, for jewellery, herbs, spices and other small items.
## What it does well
- Flip cover protects the weighing plate
- Steps for use are printed inside the lid
- Fits in a pocket, bag or drawer
- Runs on batteries
## Who it suits
People buy this scale for jewellery and gold, herbs and spices, coins and beads and small parts.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.','A folding pocket scale in a tough red case, for jewellery, herbs, spices and other small items.',1100,1,1,'/catalogue/fuzion-bx200.webp','[]'::jsonb,'Fuzion BX200 Digital Pocket Scale with Flip Cover, product photo','Flip cover protects the weighing plate
Steps for use are printed inside the lid
Fits in a pocket, bag or drawer
Runs on batteries','Jewellery and gold
Herbs and spices
Coins and beads
Small parts','{"Scale type": "Digital pocket scale", "Technology": "Digital", "Power": "Batteries, as shown", "Platform": "Stainless steel plate", "Model": "BX200"}'::jsonb,'BX200','BX200','BX200 Pocket Scale Price in Kenya, Fuzion Digital','A folding pocket scale in a tough red case, for jewellery, herbs, spices and other small items. KSh 1,100. Delivery across Kenya.',null,null,true,false,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('Constant 14192-682C Digital Pocket Scale, 300g','constant-14192-682c-300g-pocket-scale','WSK-028',(select id from categories where slug='pocket-scales'),(select id from brands where name='Constant'),'A slim folding pocket scale from Constant for small items up to 300 grams.
## What it does well
- Weighs up to 300g
- Folding cover protects the plate
- Quick start guide inside the lid
- Slim enough for a pocket
## Who it suits
People buy this scale for jewellery and gold, herbs and spices, coins and beads and craft work. It weighs up to 300 g, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.','A slim folding pocket scale from Constant for small items up to 300 grams.',0,1,1,'/catalogue/constant-14192-682c.webp','[]'::jsonb,'Constant 14192-682C Digital Pocket Scale, 300g, product photo','Weighs up to 300g
Folding cover protects the plate
Quick start guide inside the lid
Slim enough for a pocket','Jewellery and gold
Herbs and spices
Coins and beads
Craft work','{"Maximum capacity": "300 g", "Scale type": "Digital pocket scale", "Technology": "Digital", "Model": "14192-682C"}'::jsonb,'14192-682C','14192-682C','Constant 14192-682C Digital Pocket Scale, 300g','A slim folding pocket scale from Constant for small items up to 300 grams. Ask for today''s price. Delivery across Kenya.','Constant pocket scale','300 g',false,true,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('Constant 14192-683C Digital Pocket Scale, 500g','constant-14192-683c-500g-pocket-scale','WSK-029',(select id from categories where slug='pocket-scales'),(select id from brands where name='Constant'),'A 500 gram pocket scale with a backlit screen, a stainless steel plate and six weighing units.
## What it does well
- Weighs up to 500g
- Six units: g, oz, ozt, dwt, ct and gn
- Backlit LCD screen
- Brushed stainless steel plate
- Tare across the full capacity
## Who it suits
People buy this scale for jewellery and gold, gemstones and beads, herbs and spices and small parts. It weighs up to 500 g, so choose it when your heaviest normal load is comfortably below that.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.','A 500 gram pocket scale with a backlit screen, a stainless steel plate and six weighing units.',0,1,1,'/catalogue/constant-14192-683c.webp','[]'::jsonb,'Constant 14192-683C Digital Pocket Scale, 500g, product photo','Weighs up to 500g
Six units: g, oz, ozt, dwt, ct and gn
Backlit LCD screen
Brushed stainless steel plate
Tare across the full capacity','Jewellery and gold
Gemstones and beads
Herbs and spices
Small parts','{"Maximum capacity": "500 g", "Scale type": "Digital pocket scale", "Technology": "Digital", "Display": "LCD with backlight", "Platform": "Brushed stainless steel", "Units": "g, oz, ozt, dwt, ct, gn", "Tare function": "Yes, full capacity", "Model": "14192-683C"}'::jsonb,'14192-683C','14192-683C','Constant 14192-683C Digital Pocket Scale, 500g','A 500 gram pocket scale with a backlit screen, a stainless steel plate and six weighing units. Ask for today''s price. Delivery across Kenya.','Constant pocket scale','500 g',false,true,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('Kinlee DT01 Mechanical Personal Weighing Scale','kinlee-dt01-mechanical-personal-scale','WSK-030',(select id from categories where slug='body-weight-scales'),(select id from brands where name='Kinlee'),'A step-on dial scale for body weight, with a large round dial and a non-slip black mat. No batteries needed.
## What it does well
- Large round dial marked to 160kg
- No batteries needed
- Wide black mat to stand on
- Ready as soon as you step on
## Who it suits
People buy this scale for homes, gyms, schools and offices.
## How to use and care for it
Check that the pointer sits at zero before you weigh. Lower the load gently and never go above the maximum capacity. Wipe the scale dry after use to help stop rust.','A step-on dial scale for body weight, with a large round dial and a non-slip black mat. No batteries needed.',0,1,1,'/catalogue/kinlee-dt01.webp','[]'::jsonb,'Kinlee DT01 Mechanical Personal Weighing Scale, product photo','Large round dial marked to 160kg
No batteries needed
Wide black mat to stand on
Ready as soon as you step on','Homes
Gyms
Schools
Offices','{"Scale type": "Mechanical body weight scale", "Technology": "Mechanical", "Power": "None needed", "Display": "Round dial marked to 160 kg", "Model": "DT01"}'::jsonb,'DT01','DT01','Kinlee DT01 Bathroom Scale Price in Kenya','A step-on dial scale for body weight, with a large round dial and a non-slip black mat. No batteries needed. Ask for today''s price. Delivery across Kenya.',null,null,false,true,true,false);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('Electronic Price Scale with Pole Display','electronic-price-scale-pole-tomato-box','WSK-031',(select id from categories where slug='price-computing-scales'),null,'Photo from WhatsApp had no name or price. Confirm details before publishing.
## What it does well
- Pole display
## Who it suits
People buy this scale for  and grocery shops.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.','Photo from WhatsApp had no name or price. Confirm details before publishing.',0,0,1,'/catalogue/price-scale-tomato.webp','[]'::jsonb,'Electronic Price Scale with Pole Display, product photo','Pole display','Grocery shops','{"Scale type": "Price computing scale", "Technology": "Digital"}'::jsonb,'','','Electronic Price Scale with Pole Display Price in Kenya','Photo from WhatsApp had no name or price. Confirm details before publishing. Ask for today''s price. Delivery across Kenya.',null,null,false,false,false,true);
insert into products(name,slug,sku,category_id,brand_id,description,short_description,price,stock,reorder_level,image_url,gallery,image_alt,features,applications,specifications,model_number,mpn,meta_title,meta_description,product_family,variant_label,featured,new_arrival,published,noindex) values('Electronic Computing Price Scale with Pole Display','electronic-computing-price-scale-banana-box','WSK-032',(select id from categories where slug='price-computing-scales'),null,'Photo from WhatsApp had no name or price. Confirm details before publishing.
## What it does well
- Pole display
## Who it suits
People buy this scale for  and grocery shops.
## How to use and care for it
Place the scale on a hard, level surface and let the display settle at zero before you weigh. Wipe it with a dry or slightly damp cloth. Never put loads above the maximum capacity on it, even for a moment.','Photo from WhatsApp had no name or price. Confirm details before publishing.',0,0,1,'/catalogue/price-scale-banana.webp','[]'::jsonb,'Electronic Computing Price Scale with Pole Display, product photo','Pole display','Grocery shops','{"Scale type": "Price computing scale", "Technology": "Digital"}'::jsonb,'','','Electronic Computing Price Scale with Pole Display','Photo from WhatsApp had no name or price. Confirm details before publishing. Ask for today''s price. Delivery across Kenya.',null,null,false,false,false,true);
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Weighing Scale Prices in Kenya','weighing-scale-prices-in-kenya','Draft. Facts and prices must be checked before this article is published.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Weighing Scale Prices in Kenya.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Best Digital Weighing Scales in Kenya','best-digital-weighing-scales-in-kenya','Draft. Facts and prices must be checked before this article is published.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Best Digital Weighing Scales in Kenya.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Best Weighing Scales for Butcheries','best-weighing-scales-for-butcheries','Draft. Facts and prices must be checked before this article is published.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Best Weighing Scales for Butcheries.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('How to Choose a Weighing Scale','how-to-choose-a-weighing-scale','Start with the load, not the price. These five checks lead you to the right scale.
## 1. Find your heaviest load
Weigh or estimate the heaviest thing you handle in a normal week. Pick a scale rated about a quarter above it. If your sacks weigh 90kg, a 100kg scale is too tight and a 150kg scale gives room.
## 2. Decide how fine the reading must be
The smallest step a scale shows is its readability. A shop selling meat may need 5g steps. A store weighing sacks is fine with 100g steps.
## 3. Think about where it will stand
Counter, floor, hook or pocket: the place decides the type.
## 4. Check the power
Dial scales need none. Portable digital scales use batteries. Counter and platform scales usually charge from the mains.
## 5. Selling by weight?
Scales used for trade must be verified and stamped under the Weights and Measures Act. Ask about the stamp before you buy.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: How to Choose a Weighing Scale.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('30kg vs 40kg Digital Weighing Scales','30kg-vs-40kg-digital-weighing-scales','Both sizes look the same on a counter. The difference is the load they can take safely.
## Choose 30kg when
- Most sales are under 10kg
- You weigh meat, vegetables or sugar for walk-in customers
## Choose 40kg when
- You often weigh full basins, crates or half sacks
- You want more room before the scale is overloaded
## Do not forget readability
Check the smallest step on the label. A higher capacity can come with a bigger step.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: 30kg vs 40kg Digital Weighing Scales.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Best Weighing Scales for Grocery Shops','best-weighing-scales-for-grocery-shops','Draft. Facts and prices must be checked before this article is published.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Best Weighing Scales for Grocery Shops.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Platform Scale Prices in Kenya','platform-scale-prices-in-kenya','Draft. Facts and prices must be checked before this article is published.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Platform Scale Prices in Kenya.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Digital vs Mechanical Weighing Scales','digital-vs-mechanical-weighing-scales','Digital scales are easier to read and can work out prices. Mechanical scales keep going with no power.
## Digital
- Clear numbers
- Tare key takes off the weight of the bowl
- Needs batteries or charging
## Mechanical
- No power needed
- Simple and tough
- You read a pointer, so small differences are harder to see',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Digital vs Mechanical Weighing Scales.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('How to Maintain a Weighing Scale','how-to-maintain-a-weighing-scale','A few habits keep a scale reading well for longer.
- Keep it on a hard, level surface
- Let it settle at zero before the first weigh
- Never drop loads on the plate
- Stay below the maximum capacity
- Wipe away dust, blood and water after work
- Charge rechargeable models before they run flat
- Check it often with an item whose weight you know',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: How to Maintain a Weighing Scale.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Common Weighing Scale Problems','common-weighing-scale-problems','Draft. Facts and prices must be checked before this article is published.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Common Weighing Scale Problems.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Weighing Scale Calibration Costs in Kenya','weighing-scale-calibration-costs-in-kenya','Draft. Facts and prices must be checked before this article is published.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Weighing Scale Calibration Costs in Kenya.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Best Weighing Scales for Farmers','best-weighing-scales-for-farmers','Draft. Facts and prices must be checked before this article is published.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Best Weighing Scales for Farmers.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Best Weighing Scales for Supermarkets','best-weighing-scales-for-supermarkets','Draft. Facts and prices must be checked before this article is published.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Best Weighing Scales for Supermarkets.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Weighbridge Prices in Kenya','weighbridge-prices-in-kenya','Draft. Facts and prices must be checked before this article is published.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Weighbridge Prices in Kenya.');
insert into pages(title,slug,body,published,content_type,parent_slug,noindex,author_name,summary) values('Where to Buy Weighing Scales in Kenya','where-to-buy-weighing-scales-in-kenya','Draft. Facts and prices must be checked before this article is published.',false,'blog','blog',true,'Weighing Scales Kenya Team','Draft for review: Where to Buy Weighing Scales in Kenya.');
commit;
