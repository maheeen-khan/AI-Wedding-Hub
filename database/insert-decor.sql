USE weddingwala;

-- Run the whole file once (lightning icon). If any line fails, run: ROLLBACK;
START TRANSACTION;

-- [2] AJ Events Planner (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3001, 'AJ Events Planner', 'decor', 'Gulshan-e-Iqbal', 'Karachi', 'Decor and event planning for Mehndi, Nikkah, Walima and themed parties.', 295000, 405000, 'PKR 295K - 405K', 4.9, 166, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3001, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3001, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3001, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3001, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3001, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3001, 'Wedding Decor'), (3001, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3001, 'Stage Setup'), (3001, 'Themed Backdrops'), (3001, 'Farshi Setup');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3001, 'Full Venue', 'Modern, Floral, Traditional');

-- [3] SU Decorations & Event Planner (DHA Phase 2, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3002, 'SU Decorations & Event Planner', 'decor', 'DHA Phase 2', 'Karachi', 'Decoration and event planning service for Dholki setups and other family occasions.', 250000, 625000, 'PKR 250K - 625K', 5, 102, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3002, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3002, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3002, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3002, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3),
(3002, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3002, 'Wedding Decor'), (3002, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3002, 'Stage Setup'), (3002, 'Balloon Themes'), (3002, 'Dholki Setup');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3002, 'Stage & Floral', 'Modern, Floral, Traditional');

-- [4] Nexus Event & Decoration (Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3003, 'Nexus Event & Decoration', 'decor', 'Nazimabad', 'Karachi', 'Event decorator handling Mehndi decor, Milad gatherings and birthdays, also offering food.', 450000, 1125000, 'PKR 450K - 1125K', 5, 125, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3003, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3003, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3003, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3003, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3),
(3003, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3003, 'Wedding Decor'), (3003, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3003, 'Mehndi Decor'), (3003, 'Themed Setup'), (3003, 'Catering');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3003, 'Stage & Floral', 'Modern, Floral, Traditional');

-- [5] Seven Aura Events (DHA Phase 2, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3004, 'Seven Aura Events', 'decor', 'DHA Phase 2', 'Karachi', 'Event planner creating customised reception and Barat setups with floral arrangements.', 450000, 1125000, 'PKR 450K - 1125K', 5, 113, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3004, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3004, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3004, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3004, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3),
(3004, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3004, 'Wedding Decor'), (3004, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3004, 'Floral Arrangements'), (3004, 'Custom Themes'), (3004, 'Event Planning');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3004, 'Full Venue', 'Modern, Floral, Traditional');

-- [6] Al Jadeed Decoration and Event Planners (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3005, 'Al Jadeed Decoration and Event Planners', 'decor', 'Gulshan-e-Iqbal', 'Karachi', 'Decoration and event planning shop in Gulshan-e-Iqbal, reviewed well for value.', 450000, 1125000, 'PKR 450K - 1125K', 5, 27, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3005, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3005, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3005, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3005, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3),
(3005, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3005, 'Wedding Decor'), (3005, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3005, 'Event Decoration'), (3005, 'Event Planning');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3005, 'Stage & Floral', 'Modern, Floral, Traditional');

-- [7] Memon Event Planner (Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3006, 'Memon Event Planner', 'decor', 'Nazimabad', 'Karachi', 'Event decorator on Nazimabad Road No. 3 providing stage and themed setups.', 40000, 150000, 'PKR 40,000-150,000/event (est.)', 4.5, 6, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3006, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3006, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3006, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3006, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3006, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3006, 'Wedding Decor'), (3006, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3006, 'Stage Setup'), (3006, 'Themed Decor'), (3006, 'Balloons');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3006, 'Stage & Theme', 'Traditional');

-- [8] Shan Decorators & Event Planners (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3007, 'Shan Decorators & Event Planners', 'decor', 'North Nazimabad', 'Karachi', 'Decorator and event planner on Sir Syed Ahmed Road, Block H.', 50000, 200000, 'PKR 50,000-200,000/event (est.)', 4.3, 3, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3007, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3007, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3007, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3007, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3),
(3007, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3007, 'Wedding Decor'), (3007, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3007, 'Stage Setup'), (3007, 'Lighting'), (3007, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3007, 'Stage & Floral', 'Traditional');

-- [9] Big Dreams Event Planner (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3008, 'Big Dreams Event Planner', 'decor', 'North Nazimabad', 'Karachi', 'Block H event planner handling decor and food for weddings and annual dinners.', 80000, 350000, 'PKR 80,000-350,000/event (est.)', 5, 10, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3008, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3008, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3008, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3008, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3),
(3008, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3008, 'Wedding Decor'), (3008, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3008, 'Stage Setup'), (3008, 'Lighting'), (3008, 'Catering Coordination');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3008, 'Full Venue', 'Modern, Elegant');

-- [10] MR Events Planner (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3009, 'MR Events Planner', 'decor', 'North Nazimabad', 'Karachi', 'Event planner at Shalimar Centre, Block K.', 45000, 180000, 'PKR 45,000-180,000/event (est.)', 5, 2, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3009, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3009, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3009, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3009, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3),
(3009, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3009, 'Wedding Decor'), (3009, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3009, 'Stage Setup'), (3009, 'Backdrop Design'), (3009, 'Lighting');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3009, 'Stage & Backdrop', 'Minimalist');

-- [11] Rasoi Catering & Event Services (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3010, 'Rasoi Catering & Event Services', 'decor', 'North Nazimabad', 'Karachi', 'Block M business offering event decoration along with catering.', 70000, 300000, 'PKR 70,000-300,000/event (est.)', 4.9, 23, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3010, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3010, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3010, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3010, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3),
(3010, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3010, 'Wedding Decor'), (3010, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3010, 'Stage Setup'), (3010, 'Venue Decoration'), (3010, 'Catering');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3010, 'Full Venue', 'Traditional, Modern');

-- [12] Hameed Tent Decoration Service (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3011, 'Hameed Tent Decoration Service', 'decor', 'Korangi', 'Karachi', 'Tent and decoration service in Sector 35-B for weddings and events.', 30000, 120000, 'PKR 30,000-120,000/event (est.)', 4.9, 35, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3011, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3011, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3011, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3011, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3011, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3011, 'Wedding Decor'), (3011, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3011, 'Stage Setup'), (3011, 'Lighting'), (3011, 'Tent Setup');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3011, 'Tent & Stage', 'Traditional');

-- [13] Kashif Decoration Service (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3012, 'Kashif Decoration Service', 'decor', 'Korangi', 'Karachi', 'Decoration service in Sector 48-A.', 25000, 100000, 'PKR 25,000-100,000/event (est.)', 4.4, 7, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3012, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3012, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3012, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3012, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3),
(3012, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3012, 'Wedding Decor'), (3012, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3012, 'Stage Setup'), (3012, 'Lighting'), (3012, 'Tent Setup');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3012, 'Stage & Lighting', 'Traditional');

-- [14] Event Decor | Corporate Decor & Catring (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3013, 'Event Decor | Corporate Decor & Catring', 'decor', 'Korangi', 'Karachi', 'Event decor and catering service in Sector 23, Korangi Industrial Area.', 50000, 200000, 'PKR 50,000-200,000/event (est.)', 5, 5, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3013, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3013, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3013, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3013, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3),
(3013, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3013, 'Wedding Decor'), (3013, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3013, 'Stage Setup'), (3013, 'Lighting'), (3013, 'Tent Setup');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3013, 'Full Venue', 'Traditional');

-- [15] Sample Decor One (SAMPLE) (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3014, 'Sample Decor One (SAMPLE)', 'decor', 'Korangi', 'Karachi', 'Test entry, not a real business.', 40000, 150000, 'PKR 40,000-150,000/event (est.)', 0, 0, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3014, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3014, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3014, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3014, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3),
(3014, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3014, 'Wedding Decor'), (3014, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3014, 'Stage Setup'), (3014, 'Lighting'), (3014, 'Tent Setup');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3014, 'Stage & Lighting', 'Traditional');

-- [16] Sample Decor Two (SAMPLE) (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3015, 'Sample Decor Two (SAMPLE)', 'decor', 'Korangi', 'Karachi', 'Test entry, not a real business.', 60000, 220000, 'PKR 60,000-220,000/event (est.)', 0, 0, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3015, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3015, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3015, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3015, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3),
(3015, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3015, 'Wedding Decor'), (3015, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3015, 'Stage Setup'), (3015, 'Lighting'), (3015, 'Tent Setup');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3015, 'Stage & Lighting', 'Traditional');

-- [17] Moments by Adil Khan (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3016, 'Moments by Adil Khan', 'decor', 'DHA Defence', 'Karachi', 'Event decor for Mehndi, Nikkah and parties, DHA Phase 6.', 100000, 450000, 'PKR 100,000-450,000/event (est.)', 5, 33, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3016, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3016, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3016, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3016, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3016, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3016, 'Wedding Decor'), (3016, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3016, 'Stage Setup'), (3016, 'Lighting'), (3016, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3016, 'Stage & Floral', 'Traditional, Modern');

-- [18] M Ali Decoration (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3017, 'M Ali Decoration', 'decor', 'DHA Defence', 'Karachi', 'Decoration shop on South Park Avenue, DHA Phase 2 Extension.', 60000, 250000, 'PKR 60,000-250,000/event (est.)', 5, 77, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3017, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3017, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3017, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3017, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3),
(3017, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3017, 'Wedding Decor'), (3017, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3017, 'Stage Setup'), (3017, 'Lighting'), (3017, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3017, 'Stage & Floral', 'Traditional, Modern');

-- [19] MARCEM Events (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3018, 'MARCEM Events', 'decor', 'DHA Defence', 'Karachi', 'Event management with decor and catering at Zamzama.', 150000, 600000, 'PKR 150,000-600,000/event (est.)', 4.9, 228, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3018, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3018, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3018, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3018, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3),
(3018, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3018, 'Wedding Decor'), (3018, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3018, 'Stage Setup'), (3018, 'Lighting'), (3018, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3018, 'Stage & Floral', 'Traditional, Modern');

-- [20] Fatima's Decor Karachi (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3019, 'Fatima''s Decor Karachi', 'decor', 'DHA Defence', 'Karachi', 'Event decorator in DHA Phase 6.', 50000, 180000, 'PKR 50,000-180,000/event (est.)', 5, 7, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3019, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3019, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3019, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3019, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3),
(3019, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3019, 'Wedding Decor'), (3019, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3019, 'Stage Setup'), (3019, 'Lighting'), (3019, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3019, 'Stage & Floral', 'Traditional, Modern');

-- [21] MG Food & Event Planners (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3020, 'MG Food & Event Planners', 'decor', 'DHA Defence', 'Karachi', 'Decor and food for weddings, DHA Phase 2 Extension.', 80000, 350000, 'PKR 80,000-350,000/event (est.)', 4.9, 47, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3020, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3020, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3020, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3020, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3),
(3020, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3020, 'Wedding Decor'), (3020, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3020, 'Stage Setup'), (3020, 'Lighting'), (3020, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3020, 'Stage & Floral', 'Traditional, Modern');

-- [22] Bakhoob Event Planners (University Road, Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3021, 'Bakhoob Event Planners', 'decor', 'University Road, Gulshan-e-Iqbal', 'Karachi', 'Event planner on Main University Road for Mehndi, Barat and rooftop decor.', 60000, 250000, 'PKR 60,000-250,000/event (est.)', 4.8, 8, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3021, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3021, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3021, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3021, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3021, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3021, 'Wedding Decor'), (3021, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3021, 'Stage Setup'), (3021, 'Lighting'), (3021, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3021, 'Stage & Floral', 'Traditional, Modern');

-- [23] Gulshan Decorators & Caterers (University Road, Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3022, 'Gulshan Decorators & Caterers', 'decor', 'University Road, Gulshan-e-Iqbal', 'Karachi', 'Decoration and catering shop on Main University Road.', 50000, 220000, 'PKR 50,000-220,000/event (est.)', 5, 8, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3022, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3022, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3022, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3022, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3),
(3022, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3022, 'Wedding Decor'), (3022, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3022, 'Stage Setup'), (3022, 'Lighting'), (3022, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3022, 'Stage & Floral', 'Traditional, Modern');

-- [24] Karachi Event Planners (Gulistan-e-Johar Block 1, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3023, 'Karachi Event Planners', 'decor', 'Gulistan-e-Johar Block 1', 'Karachi', 'Event planners offering reception and party decor.', 60000, 280000, 'PKR 60,000-280,000/event (est.)', 4.9, 15, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3023, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3023, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3023, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3023, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3),
(3023, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3023, 'Wedding Decor'), (3023, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3023, 'Stage Setup'), (3023, 'Lighting'), (3023, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3023, 'Stage & Floral', 'Traditional, Modern');

-- [25] Celebration Event Planner (University Road, Gulzar-e-Hijri, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3024, 'Celebration Event Planner', 'decor', 'University Road, Gulzar-e-Hijri', 'Karachi', 'Event decor and party supplies.', 30000, 120000, 'PKR 30,000-120,000/event (est.)', 4.3, 6, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3024, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3024, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3024, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3024, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3),
(3024, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3024, 'Wedding Decor'), (3024, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3024, 'Stage Setup'), (3024, 'Lighting'), (3024, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3024, 'Stage & Floral', 'Traditional, Modern');

-- [26] Flower Heaven Decor (Gulshan-e-Iqbal Block 1, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3025, 'Flower Heaven Decor', 'decor', 'Gulshan-e-Iqbal Block 1', 'Karachi', 'Floral decor for weddings and events.', 40000, 200000, 'PKR 40,000-200,000/event (est.)', 4.8, 125, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3025, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3025, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3025, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3025, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3),
(3025, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3025, 'Wedding Decor'), (3025, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3025, 'Stage Setup'), (3025, 'Lighting'), (3025, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3025, 'Stage & Floral', 'Traditional, Modern');

-- [27] MR Decorations (MREVENTS.PK) (Saddar, Soldier Bazaar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3026, 'MR Decorations (MREVENTS.PK)', 'decor', 'Saddar, Soldier Bazaar', 'Karachi', 'Event and decoration service in the Saddar, Soldier Bazaar area.', 40000, 160000, 'PKR 40,000-160,000/event (est.)', 4.7, 6, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3026, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3026, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3026, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3026, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3026, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3026, 'Wedding Decor'), (3026, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3026, 'Stage Setup'), (3026, 'Lighting'), (3026, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3026, 'Stage & Floral', 'Traditional, Modern');

-- [28] Haji Alnoor Decoration and Catering (Lines Area (near Saddar), Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3027, 'Haji Alnoor Decoration and Catering', 'decor', 'Lines Area (near Saddar)', 'Karachi', 'Event and decoration service in the Lines Area (near Saddar) area.', 40000, 150000, 'PKR 40,000-150,000/event (est.)', 5, 8, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3027, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3027, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3027, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3027, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3),
(3027, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3027, 'Wedding Decor'), (3027, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3027, 'Stage Setup'), (3027, 'Lighting'), (3027, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3027, 'Stage & Floral', 'Traditional, Modern');

-- [29] Haneen Decoration & Event Planner (Jahangir Road, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3028, 'Haneen Decoration & Event Planner', 'decor', 'Jahangir Road', 'Karachi', 'Event and decoration service in the Jahangir Road area.', 30000, 120000, 'PKR 30,000-120,000/event (est.)', 5, 2, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3028, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3028, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3028, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3028, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3),
(3028, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3028, 'Wedding Decor'), (3028, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3028, 'Stage Setup'), (3028, 'Lighting'), (3028, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3028, 'Stage & Floral', 'Traditional, Modern');

-- [30] Memon Decoration Service (Kharadar (near Saddar), Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3029, 'Memon Decoration Service', 'decor', 'Kharadar (near Saddar)', 'Karachi', 'Event and decoration service in the Kharadar (near Saddar) area.', 35000, 140000, 'PKR 35,000-140,000/event (est.)', 4.3, 6, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3029, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3029, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3029, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3029, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3),
(3029, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3029, 'Wedding Decor'), (3029, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3029, 'Stage Setup'), (3029, 'Lighting'), (3029, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3029, 'Stage & Floral', 'Traditional, Modern');

-- [31] Guru Fireworks and Event Management (M.A. Jinnah Road, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3030, 'Guru Fireworks and Event Management', 'decor', 'M.A. Jinnah Road', 'Karachi', 'Event and decoration service in the M.A. Jinnah Road area.', 20000, 90000, 'PKR 20,000-90,000/event (est.)', 4.9, 41, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3030, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3030, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3030, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3030, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3),
(3030, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3030, 'Wedding Decor'), (3030, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3030, 'Stage Setup'), (3030, 'Lighting'), (3030, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3030, 'Stage & Floral', 'Traditional, Modern');

-- [32] ZH Fashion and Event Planner (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3031, 'ZH Fashion and Event Planner', 'decor', 'Tariq Road, PECHS', 'Karachi', 'Event and decoration service in the Tariq Road, PECHS area.', 70000, 300000, 'PKR 70,000-300,000/event (est.)', 4.8, 38, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3031, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3031, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3031, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3031, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3031, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3031, 'Wedding Decor'), (3031, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3031, 'Stage Setup'), (3031, 'Lighting'), (3031, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3031, 'Stage & Floral', 'Traditional, Modern');

-- [33] DEMS Event Management Services (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3032, 'DEMS Event Management Services', 'decor', 'Tariq Road, PECHS', 'Karachi', 'Event and decoration service in the Tariq Road, PECHS area.', 80000, 320000, 'PKR 80,000-320,000/event (est.)', 5, 16, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3032, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3032, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3032, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3032, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3),
(3032, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3032, 'Wedding Decor'), (3032, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3032, 'Stage Setup'), (3032, 'Lighting'), (3032, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3032, 'Stage & Floral', 'Traditional, Modern');

-- [34] Ronaq Food and Decor (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3033, 'Ronaq Food and Decor', 'decor', 'Tariq Road, PECHS', 'Karachi', 'Event and decoration service in the Tariq Road, PECHS area.', 60000, 250000, 'PKR 60,000-250,000/event (est.)', 5, 11, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3033, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3033, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3033, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3033, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3),
(3033, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3033, 'Wedding Decor'), (3033, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3033, 'Stage Setup'), (3033, 'Lighting'), (3033, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3033, 'Stage & Floral', 'Traditional, Modern');

-- [35] Festies Event Management (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3034, 'Festies Event Management', 'decor', 'Tariq Road, PECHS', 'Karachi', 'Event and decoration service in the Tariq Road, PECHS area.', 50000, 220000, 'PKR 50,000-220,000/event (est.)', 5, 14, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3034, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3034, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3034, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3034, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3),
(3034, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3034, 'Wedding Decor'), (3034, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3034, 'Stage Setup'), (3034, 'Lighting'), (3034, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3034, 'Stage & Floral', 'Traditional, Modern');

-- [36] The Green Garden by Mauritius Wala Events (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3035, 'The Green Garden by Mauritius Wala Events', 'decor', 'Tariq Road, PECHS', 'Karachi', 'Event and decoration service in the Tariq Road, PECHS area.', 60000, 240000, 'PKR 60,000-240,000/event (est.)', 5, 1, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3035, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3035, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3035, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3035, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3),
(3035, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3035, 'Wedding Decor'), (3035, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3035, 'Stage Setup'), (3035, 'Lighting'), (3035, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3035, 'Stage & Floral', 'Traditional, Modern');

-- [37] Delhi Wala Decorator (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3036, 'Delhi Wala Decorator', 'decor', 'Clifton', 'Karachi', 'Event and decoration service in the Clifton area.', 50000, 200000, 'PKR 50,000-200,000/event (est.)', 4.9, 8, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3036, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3036, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3036, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3036, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3036, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3036, 'Wedding Decor'), (3036, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3036, 'Stage Setup'), (3036, 'Lighting'), (3036, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3036, 'Stage & Floral', 'Traditional, Modern');

-- [38] Fine Decoration Event Planner (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3037, 'Fine Decoration Event Planner', 'decor', 'Clifton', 'Karachi', 'Event and decoration service in the Clifton area.', 60000, 220000, 'PKR 60,000-220,000/event (est.)', 4.6, 16, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3037, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3037, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3037, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3037, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3),
(3037, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3037, 'Wedding Decor'), (3037, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3037, 'Stage Setup'), (3037, 'Lighting'), (3037, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3037, 'Stage & Floral', 'Traditional, Modern');

-- [39] Eventualle Events (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3038, 'Eventualle Events', 'decor', 'Clifton', 'Karachi', 'Event and decoration service in the Clifton area.', 150000, 600000, 'PKR 150,000-600,000/event (est.)', 4.4, 166, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3038, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3038, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3038, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3038, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3),
(3038, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3038, 'Wedding Decor'), (3038, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3038, 'Stage Setup'), (3038, 'Lighting'), (3038, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3038, 'Stage & Floral', 'Traditional, Modern');

-- [40] Khalifa Jee Decorators (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3039, 'Khalifa Jee Decorators', 'decor', 'Clifton', 'Karachi', 'Event and decoration service in the Clifton area.', 60000, 240000, 'PKR 60,000-240,000/event (est.)', 5, 1, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3039, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3039, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3039, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3039, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3),
(3039, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3039, 'Wedding Decor'), (3039, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3039, 'Stage Setup'), (3039, 'Lighting'), (3039, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3039, 'Stage & Floral', 'Traditional, Modern');

-- [41] Aman Tent House and Event Planner (Delhi Colony, Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3040, 'Aman Tent House and Event Planner', 'decor', 'Delhi Colony, Clifton', 'Karachi', 'Event and decoration service in the Delhi Colony, Clifton area.', 40000, 150000, 'PKR 40,000-150,000/event (est.)', 4, 12, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3040, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3040, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3040, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3040, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3),
(3040, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3040, 'Wedding Decor'), (3040, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3040, 'Stage Setup'), (3040, 'Lighting'), (3040, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3040, 'Stage & Floral', 'Traditional, Modern');

-- [42] Ovais Events (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3041, 'Ovais Events', 'decor', 'Gulshan-e-Iqbal', 'Karachi', 'Event and decoration service in the Gulshan-e-Iqbal area.', 50000, 220000, 'PKR 50,000-220,000/event (est.)', 3.9, 64, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3041, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3041, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3041, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3041, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3041, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3041, 'Wedding Decor'), (3041, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3041, 'Stage Setup'), (3041, 'Lighting'), (3041, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3041, 'Stage & Floral', 'Traditional, Modern');

-- [43] E A H Events & Caterers (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3042, 'E A H Events & Caterers', 'decor', 'Gulshan-e-Iqbal', 'Karachi', 'Event and decoration service in the Gulshan-e-Iqbal area.', 60000, 240000, 'PKR 60,000-240,000/event (est.)', 4.7, 21, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3042, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3042, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3042, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3042, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3),
(3042, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3042, 'Wedding Decor'), (3042, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3042, 'Stage Setup'), (3042, 'Lighting'), (3042, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3042, 'Stage & Floral', 'Traditional, Modern');

-- [44] Faizan Events & Decorators (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3043, 'Faizan Events & Decorators', 'decor', 'Gulshan-e-Iqbal', 'Karachi', 'Event and decoration service in the Gulshan-e-Iqbal area.', 40000, 200000, 'PKR 40,000-200,000/event (est.)', 3.5, 27, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3043, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3043, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3043, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3043, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3),
(3043, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3043, 'Wedding Decor'), (3043, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3043, 'Stage Setup'), (3043, 'Lighting'), (3043, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3043, 'Stage & Floral', 'Traditional, Modern');

-- [45] MM Caterers & Decorators (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3044, 'MM Caterers & Decorators', 'decor', 'Gulshan-e-Iqbal', 'Karachi', 'Event and decoration service in the Gulshan-e-Iqbal area.', 45000, 180000, 'PKR 45,000-180,000/event (est.)', 5, 7, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3044, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3044, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3044, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3044, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3),
(3044, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3044, 'Wedding Decor'), (3044, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3044, 'Stage Setup'), (3044, 'Lighting'), (3044, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3044, 'Stage & Floral', 'Traditional, Modern');

-- [46] Marcem Events Gulshan Branch (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3045, 'Marcem Events Gulshan Branch', 'decor', 'Gulshan-e-Iqbal', 'Karachi', 'Event and decoration service in the Gulshan-e-Iqbal area.', 120000, 500000, 'PKR 120,000-500,000/event (est.)', 4.8, 26, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3045, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3045, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3045, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3045, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3),
(3045, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3045, 'Wedding Decor'), (3045, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3045, 'Stage Setup'), (3045, 'Lighting'), (3045, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3045, 'Stage & Floral', 'Traditional, Modern');

-- [47] Shah Elan Events & Catering (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3046, 'Shah Elan Events & Catering', 'decor', 'Federal B Area', 'Karachi', 'Event and decoration service in the Federal B Area area.', 40000, 180000, 'PKR 40,000-180,000/event (est.)', 5, 21, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3046, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3046, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3046, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3046, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3046, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3046, 'Wedding Decor'), (3046, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3046, 'Stage Setup'), (3046, 'Lighting'), (3046, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3046, 'Stage & Floral', 'Traditional, Modern');

-- [48] R.K Event Planner (Sharifabad, Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3047, 'R.K Event Planner', 'decor', 'Sharifabad, Federal B Area', 'Karachi', 'Event and decoration service in the Sharifabad, Federal B Area area.', 35000, 150000, 'PKR 35,000-150,000/event (est.)', 4.9, 19, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3047, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3047, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3047, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3047, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3),
(3047, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3047, 'Wedding Decor'), (3047, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3047, 'Stage Setup'), (3047, 'Lighting'), (3047, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3047, 'Stage & Floral', 'Traditional, Modern');

-- [49] Dream Event Organizer (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3048, 'Dream Event Organizer', 'decor', 'Federal B Area', 'Karachi', 'Event and decoration service in the Federal B Area area.', 30000, 120000, 'PKR 30,000-120,000/event (est.)', 5, 3, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3048, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3048, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3048, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3048, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3),
(3048, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3048, 'Wedding Decor'), (3048, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3048, 'Stage Setup'), (3048, 'Lighting'), (3048, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3048, 'Stage & Floral', 'Traditional, Modern');

-- [50] Atta-E-Zehra Catering & Event Planner (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3049, 'Atta-E-Zehra Catering & Event Planner', 'decor', 'Federal B Area', 'Karachi', 'Event and decoration service in the Federal B Area area.', 50000, 200000, 'PKR 50,000-200,000/event (est.)', 5, 23, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3049, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3049, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3049, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3049, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3),
(3049, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3049, 'Wedding Decor'), (3049, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3049, 'Stage Setup'), (3049, 'Lighting'), (3049, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3049, 'Stage & Floral', 'Traditional, Modern');

-- [51] Ahmed Party Decorators (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3050, 'Ahmed Party Decorators', 'decor', 'Federal B Area', 'Karachi', 'Event and decoration service in the Federal B Area area.', 25000, 100000, 'PKR 25,000-100,000/event (est.)', 4.5, 2, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3050, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3050, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3050, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3050, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3),
(3050, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3050, 'Wedding Decor'), (3050, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3050, 'Stage Setup'), (3050, 'Lighting'), (3050, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3050, 'Stage & Floral', 'Traditional, Modern');

-- [52] Almeer Events (Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3051, 'Almeer Events', 'decor', 'Malir', 'Karachi', 'Event and decoration service in the Malir area.', 40000, 160000, 'PKR 40,000-160,000/event (est.)', 4.9, 35, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3051, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3051, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3051, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3051, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3051, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3051, 'Wedding Decor'), (3051, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3051, 'Stage Setup'), (3051, 'Lighting'), (3051, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3051, 'Stage & Floral', 'Traditional, Modern');

-- [53] Avanza Wedding Events (Model Colony, Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3052, 'Avanza Wedding Events', 'decor', 'Model Colony, Malir', 'Karachi', 'Event and decoration service in the Model Colony, Malir area.', 40000, 170000, 'PKR 40,000-170,000/event (est.)', 5, 24, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3052, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3052, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3052, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3052, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3),
(3052, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3052, 'Wedding Decor'), (3052, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3052, 'Stage Setup'), (3052, 'Lighting'), (3052, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3052, 'Stage & Floral', 'Traditional, Modern');

-- [54] Sumaish Events (Model Colony, Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3053, 'Sumaish Events', 'decor', 'Model Colony, Malir', 'Karachi', 'Event and decoration service in the Model Colony, Malir area.', 35000, 140000, 'PKR 35,000-140,000/event (est.)', 4.8, 4, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3053, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3053, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3053, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3053, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3),
(3053, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3053, 'Wedding Decor'), (3053, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3053, 'Stage Setup'), (3053, 'Lighting'), (3053, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3053, 'Stage & Floral', 'Traditional, Modern');

-- [55] A K Decoration and Event Planner (Model Colony, Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3054, 'A K Decoration and Event Planner', 'decor', 'Model Colony, Malir', 'Karachi', 'Event and decoration service in the Model Colony, Malir area.', 25000, 100000, 'PKR 25,000-100,000/event (est.)', 5, 1, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3054, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3054, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3054, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3054, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3),
(3054, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3054, 'Wedding Decor'), (3054, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3054, 'Stage Setup'), (3054, 'Lighting'), (3054, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3054, 'Stage & Floral', 'Traditional, Modern');

-- [56] Sparkle on Events (Model Colony, Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3055, 'Sparkle on Events', 'decor', 'Model Colony, Malir', 'Karachi', 'Event and decoration service in the Model Colony, Malir area.', 25000, 100000, 'PKR 25,000-100,000/event (est.)', 5, 1, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3055, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3055, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3055, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3055, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3),
(3055, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3055, 'Wedding Decor'), (3055, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3055, 'Stage Setup'), (3055, 'Lighting'), (3055, 'Floral Arrangements');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3055, 'Stage & Floral', 'Traditional, Modern');

-- [57] Syed Decorators (DHA / Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3056, 'Syed Decorators', 'decor', 'DHA / Clifton', 'Karachi', 'Custom stage, floral backdrop, walkway, and lighting decorators for Mehndi, Barat, and Walima.', 280000, 1200000, 'PKR 280K - 1.2M', 4.8, 140, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3056, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3056, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3056, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3056, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3056, 'Wedding Decor'), (3056, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3056, 'Stage Setup'), (3056, 'Floral Arrangements'), (3056, 'Lighting Setup'), (3056, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3056, 'Stage & Floral', 'Modern, Floral, Traditional');

-- [58] Aura Floral & Stage (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3057, 'Aura Floral & Stage', 'decor', 'Gulshan-e-Iqbal', 'Karachi', 'Gulshan-e-Iqbal decor studio specializing in marigold Mehndi setups, swings, and entrance arches.', 160000, 550000, 'PKR 160K - 550K', 4.7, 92, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3057, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3057, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3057, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3057, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3057, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3057, 'Wedding Decor'), (3057, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3057, 'Stage Setup'), (3057, 'Floral Arrangements'), (3057, 'Lighting Setup'), (3057, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3057, 'Full Venue', 'Festive, Traditional');

-- [59] Roshni Event Styling (PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3058, 'Roshni Event Styling', 'decor', 'PECHS', 'Karachi', 'Stage and chandelier decorators creating formal Barat and pastel Walima backdrops.', 240000, 850000, 'PKR 240K - 850K', 4.8, 118, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3058, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3058, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3058, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3058, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3058, 'Wedding Decor'), (3058, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3058, 'Stage Setup'), (3058, 'Floral Arrangements'), (3058, 'Lighting Setup'), (3058, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3058, 'Stage & Lighting', 'Royal, Minimalist');

-- [60] Clifton Petals Decor (Clifton Block 4, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3059, 'Clifton Petals Decor', 'decor', 'Clifton Block 4', 'Karachi', 'Luxury floral arrangements, table centerpieces, and Nikkah lounge styling across Clifton.', 350000, 1500000, 'PKR 350K - 1.5M', 4.9, 77, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3059, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3059, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3059, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3059, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3059, 'Wedding Decor'), (3059, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3059, 'Stage Setup'), (3059, 'Floral Arrangements'), (3059, 'Lighting Setup'), (3059, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3059, 'Floral & Lounge', 'Luxury, Editorial');

-- [61] Johar Stage Craft (Gulistan-e-Johar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3060, 'Johar Stage Craft', 'decor', 'Gulistan-e-Johar', 'Karachi', 'Budget-to-mid-range decor team offering backdrops, photo booths, and aisle runners.', 95000, 340000, 'PKR 95K - 340K', 4.6, 83, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3060, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3060, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3060, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3060, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3060, 'Wedding Decor'), (3060, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3060, 'Stage Setup'), (3060, 'Floral Arrangements'), (3060, 'Lighting Setup'), (3060, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3060, 'Stage Setup', 'Contemporary');

-- [62] Nazimabad Mandap & Decor (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3061, 'Nazimabad Mandap & Decor', 'decor', 'North Nazimabad', 'Karachi', 'North Nazimabad decorators for home Dholkis, marquee stages, and bridal room styling.', 110000, 390000, 'PKR 110K - 390K', 4.7, 105, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3061, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3061, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3061, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3061, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3061, 'Wedding Decor'), (3061, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3061, 'Stage Setup'), (3061, 'Floral Arrangements'), (3061, 'Lighting Setup'), (3061, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3061, 'Full Venue', 'Traditional, Floral');

-- [63] Zariya Backdrop Studio (Bahadurabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3062, 'Zariya Backdrop Studio', 'decor', 'Bahadurabad', 'Karachi', 'Statement backdrop walls, neon signage, and reception table styling for modern couples.', 180000, 620000, 'PKR 180K - 620K', 4.8, 69, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3062, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3062, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3062, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3062, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3062, 'Wedding Decor'), (3062, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3062, 'Stage Setup'), (3062, 'Floral Arrangements'), (3062, 'Lighting Setup'), (3062, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3062, 'Stage & Backdrop', 'Modern, Chic');

-- [64] Karsaz Lights & Truss (Karsaz, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3063, 'Karsaz Lights & Truss', 'decor', 'Karsaz', 'Karachi', 'Architectural trussing, warm fairy-light canopies, and entrance tunnel installations.', 220000, 780000, 'PKR 220K - 780K', 4.7, 88, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3063, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3063, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3063, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3063, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3063, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3063, 'Wedding Decor'), (3063, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3063, 'Stage Setup'), (3063, 'Floral Arrangements'), (3063, 'Lighting Setup'), (3063, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3063, 'Lighting & Truss', 'Dramatic, Warm');

-- [65] Malir Bloom Events (Malir Cantt, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3064, 'Malir Bloom Events', 'decor', 'Malir Cantt', 'Karachi', 'Cantonment and Malir decorator providing marquee floral pillars and seating themes.', 150000, 480000, 'PKR 150K - 480K', 4.6, 54, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3064, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3064, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3064, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3064, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3064, 'Wedding Decor'), (3064, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3064, 'Stage Setup'), (3064, 'Floral Arrangements'), (3064, 'Lighting Setup'), (3064, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3064, 'Stage & Floral', 'Classic, Floral');

-- [66] Dhoraji Dholki Decor (Dhoraji, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3065, 'Dhoraji Dholki Decor', 'decor', 'Dhoraji', 'Karachi', 'Vibrant Mayoun, Dholki, and Mehndi decor with brass urli bowls and woven seating.', 85000, 290000, 'PKR 85K - 290K', 4.8, 96, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3065, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3065, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3065, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3065, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3065, 'Wedding Decor'), (3065, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3065, 'Stage Setup'), (3065, 'Floral Arrangements'), (3065, 'Lighting Setup'), (3065, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3065, 'Themed Setup', 'Cultural, Vibrant');

-- [67] Sadaf Lounge & Decor (DHA Phase 6, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3066, 'Sadaf Lounge & Decor', 'decor', 'DHA Phase 6', 'Karachi', 'Bespoke reception lounges, velvet sofas, and mirror-panel stage designs.', 320000, 1350000, 'PKR 320K - 1.35M', 4.9, 61, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3066, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3066, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3066, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3066, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3066, 'Wedding Decor'), (3066, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3066, 'Stage Setup'), (3066, 'Floral Arrangements'), (3066, 'Lighting Setup'), (3066, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3066, 'Stage & Lounge', 'Royal, Contemporary');

-- [68] Scheme 33 Marquee Stylists (Scheme 33, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3067, 'Scheme 33 Marquee Stylists', 'decor', 'Scheme 33', 'Karachi', 'Large-scale marquee ceiling drapes, aisle florals, and guest table styling.', 200000, 700000, 'PKR 200K - 700K', 4.6, 73, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3067, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3067, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3067, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3067, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3067, 'Wedding Decor'), (3067, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3067, 'Stage Setup'), (3067, 'Floral Arrangements'), (3067, 'Lighting Setup'), (3067, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3067, 'Full Venue', 'Grand, Traditional');

-- [69] Firdous Floral Art (Tariq Road, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3068, 'Firdous Floral Art', 'decor', 'Tariq Road', 'Karachi', 'Fresh and silk floral installations, bridal car bouquets, and Nikkah arches.', 120000, 430000, 'PKR 120K - 430K', 4.7, 112, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3068, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3068, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3068, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3068, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3068, 'Wedding Decor'), (3068, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3068, 'Stage Setup'), (3068, 'Floral Arrangements'), (3068, 'Lighting Setup'), (3068, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3068, 'Floral Decor', 'Romantic, Floral');

-- [70] Saddar Heritage Decor (Saddar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3069, 'Saddar Heritage Decor', 'decor', 'Saddar', 'Karachi', 'Classic drapery, brass candelabras, and formal reception stage setups.', 140000, 460000, 'PKR 140K - 460K', 4.6, 81, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3069, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3069, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3069, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3069, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3069, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3069, 'Wedding Decor'), (3069, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3069, 'Stage Setup'), (3069, 'Floral Arrangements'), (3069, 'Lighting Setup'), (3069, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3069, 'Stage Setup', 'Vintage, Formal');

-- [71] Korangi Event Frames (Korangi Crossing, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3070, 'Korangi Event Frames', 'decor', 'Korangi Crossing', 'Karachi', 'Affordable stage backdrops, entrance gates, and lighting packages for family events.', 75000, 260000, 'PKR 75K - 260K', 4.5, 67, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3070, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', TRUE, 0),
(3070, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 1),
(3070, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 2),
(3070, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3070, 'Wedding Decor'), (3070, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3070, 'Stage Setup'), (3070, 'Floral Arrangements'), (3070, 'Lighting Setup'), (3070, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3070, 'Backdrop & Gate', 'Simple, Festive');

-- [72] Noorani Canopy Co. (Shahrah-e-Faisal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3071, 'Noorani Canopy Co.', 'decor', 'Shahrah-e-Faisal', 'Karachi', 'Outdoor lawn canopies, chandelier rigs, and walkway lanterns along Shahrah-e-Faisal.', 260000, 920000, 'PKR 260K - 920K', 4.8, 94, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3071, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', TRUE, 0),
(3071, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 1),
(3071, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 2),
(3071, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3071, 'Wedding Decor'), (3071, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3071, 'Stage Setup'), (3071, 'Floral Arrangements'), (3071, 'Lighting Setup'), (3071, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3071, 'Canopy & Lighting', 'Garden, Luxury');

-- [73] Zohaib & Co. Decor (DHA Phase 5, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3072, 'Zohaib & Co. Decor', 'decor', 'DHA Phase 5', 'Karachi', 'Editorial wedding design studio specializing in monochrome, ivory, and sculptural stages.', 400000, 1800000, 'PKR 400K - 1.8M', 4.9, 58, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3072, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', TRUE, 0),
(3072, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 1),
(3072, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 2),
(3072, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3072, 'Wedding Decor'), (3072, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3072, 'Stage Setup'), (3072, 'Floral Arrangements'), (3072, 'Lighting Setup'), (3072, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3072, 'Full Venue', 'Editorial, Luxury');

-- [74] Gulberg Craft Decor (Gulberg, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3073, 'Gulberg Craft Decor', 'decor', 'Gulberg', 'Karachi', 'Gulberg-based decorators offering Mehndi swings, floral walls, and photo corners.', 135000, 450000, 'PKR 135K - 450K', 4.7, 79, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3073, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', TRUE, 0),
(3073, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', FALSE, 1),
(3073, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 2),
(3073, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3073, 'Wedding Decor'), (3073, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3073, 'Stage Setup'), (3073, 'Floral Arrangements'), (3073, 'Lighting Setup'), (3073, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3073, 'Stage & Photo Booth', 'Playful, Floral');

-- [75] Bahria Horizon Decor (Bahria Town Karachi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3074, 'Bahria Horizon Decor', 'decor', 'Bahria Town Karachi', 'Karachi', 'Event decorators serving Bahria Town marquees and farmhouses with full setup/dismantle.', 210000, 760000, 'PKR 210K - 760K', 4.8, 66, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3074, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3074, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3074, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3074, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3074, 'Wedding Decor'), (3074, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3074, 'Stage Setup'), (3074, 'Floral Arrangements'), (3074, 'Lighting Setup'), (3074, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3074, 'Full Venue', 'Modern, Grand');

-- [76] Boat Basin Atelier (Boat Basin, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (3075, 'Boat Basin Atelier', 'decor', 'Boat Basin', 'Karachi', 'Intimate Nikkah table styling, candlelit aisles, and reception floral arches.', 190000, 640000, 'PKR 190K - 640K', 4.8, 52, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(3075, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/e3e7b82b-a7fd-484c-acda-4d5e6ebf6412-wedding-decor-ideas-for-mehndi-barat-and-walima-stages-ai-c77271d7c912f86d.webp', TRUE, 0),
(3075, 'https://res.cloudinary.com/dpmay7xjq/image/upload/v1783590106/shaadighar/blog/zyl1jnsx6hwm2hqqasvk.jpg', FALSE, 1),
(3075, 'https://www.a2zeventssolutionz.com/wp-content/uploads/2026/10/nikkah-ceremony.jpg', FALSE, 2),
(3075, 'https://flowerbouquet.pk/cdn/shop/collections/WhatsApp_Image_2026-06-23_at_5.08.04_PM.jpg?v=1782558072&width=1500', FALSE, 3),
(3075, 'https://img.magnific.com/premium-photo/elegant-indianpakistani-wedding-stage-luxurious-decor-celebrating-cultural-traditions-festive_1124573-72299.jpg?semt=ais_hybrid&w=740&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (3075, 'Wedding Decor'), (3075, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (3075, 'Stage Setup'), (3075, 'Floral Arrangements'), (3075, 'Lighting Setup'), (3075, 'Backdrop Design');
INSERT INTO decor_details (vendor_id, decor_type, theme) VALUES (3075, 'Intimate & Floral', 'Minimalist, Romantic');

COMMIT;

SELECT COUNT(*) AS decor FROM vendors WHERE category = 'decor';