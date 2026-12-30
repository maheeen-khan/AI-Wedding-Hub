USE weddingwala;

-- Run the whole file once. If any line fails, run: ROLLBACK;
START TRANSACTION;
ROLLBACK;
-- [1] Al-Jannat Catering (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1001, 'Al-Jannat Catering', 'catering', 'Gulshan-e-Iqbal', 'Karachi', 'Caterer for Mehndi, Barat and Walima with Pakistani, BBQ and Chinese menus priced per head.', 450, 670, 'PKR 450-670/head', 4.9, 782, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1001, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1001, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1001, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1001, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3),
(1001, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1001, 'Catering'), (1001, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1001, 'Live BBQ'), (1001, 'Desserts'), (1001, 'Welcome Drinks');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1001, 100, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [2] The Heaven Catering (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1002, 'The Heaven Catering', 'catering', 'Federal B Area', 'Karachi', 'Catering service for weddings, engagements and farmhouse events, praised for BBQ and biryani.', 850, 1615, 'PKR 850-1,615/head', 5, 83, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1002, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1002, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1002, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2),
(1002, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 3),
(1002, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1002, 'Catering'), (1002, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1002, 'BBQ'), (1002, 'Desserts'), (1002, 'Welcome Drinks');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1002, 100, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [3] Asif Caterers (Gulberg, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1003, 'Asif Caterers', 'catering', 'Gulberg', 'Karachi', 'Karachi caterer operating since 1990, serving weddings, corporate events and family functions.', 1400, 2660, 'PKR 1,400-2,660/head', 4.9, 521, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1003, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1003, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1003, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2),
(1003, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(1003, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1003, 'Catering'), (1003, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1003, 'Buffet Service'), (1003, 'Pakistani Cuisine');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1003, 100, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [4] Al Barkat Catering (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1004, 'Al Barkat Catering', 'catering', 'Gulshan-e-Iqbal', 'Karachi', 'Caterer offering Pakistani, BBQ and grill menus for Valima and family events.', 1100, 2090, 'PKR 1,100-2,090/head', 4.6, 209, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1004, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1004, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1004, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1004, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1004, 'Catering'), (1004, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1004, 'BBQ'), (1004, 'Salads'), (1004, 'Welcome Drinks'), (1004, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1004, 100, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [5] Al Faraz Catering & Events (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1005, 'Al Faraz Catering & Events', 'catering', 'Federal B Area', 'Karachi', 'Catering and events service for large family functions, known for biryani and attentive staff.', 1100, 2090, 'PKR 1,100-2,090/head', 4.9, 89, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1005, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1005, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1005, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2),
(1005, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1005, 'Catering'), (1005, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1005, 'Dietary Requests'), (1005, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1005, 100, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [6] Bin Alam Caterers (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1006, 'Bin Alam Caterers', 'catering', 'North Nazimabad', 'Karachi', 'Caterer based at Hyderi, Block G, known for biryani, karahi and tikka at events of all sizes.', 900, 2000, 'PKR 900-2,000/head (est.)', 4.8, 39, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1006, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1006, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1006, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1006, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1006, 'Catering'), (1006, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1006, 'Biryani'), (1006, 'Karahi'), (1006, 'BBQ'), (1006, 'Delivery');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1006, 50, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [7] Choudhry Mateen Caterers (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1007, 'Choudhry Mateen Caterers', 'catering', 'North Nazimabad', 'Karachi', 'Block M caterer serving weddings, birthdays and parties with biryani, karahi and katakat.', 1000, 2500, 'PKR 1,000-2,500/head (est.)', 4.1, 622, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1007, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1007, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1007, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2),
(1007, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1007, 'Catering'), (1007, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1007, 'Biryani'), (1007, 'Karahi'), (1007, 'Katakat'), (1007, 'Delivery');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1007, 50, 'On-site & Delivery', 'Both Available', '10-day Notice');

-- [8] Pakistan Pakwan House (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1008, 'Pakistan Pakwan House', 'catering', 'North Nazimabad', 'Karachi', 'Long-running event caterer in Block H, known for biryani and kunna gosht.', 1100, 2400, 'PKR 1,100-2,400/head (est.)', 4.3, 154, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1008, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1008, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1008, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2),
(1008, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1008, 'Catering'), (1008, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1008, 'Biryani'), (1008, 'Kunna Gosht'), (1008, 'BBQ'), (1008, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1008, 100, 'On-site & Delivery', 'Buffet', '10-day Notice');

-- [9] Babu Siraj Pakwan Centre (Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1009, 'Babu Siraj Pakwan Centre', 'catering', 'Nazimabad', 'Karachi', 'Pakwan centre near Paposh Nagar that cooks for Shadi and Walima dinners.', 800, 1800, 'PKR 800-1,800/head (est.)', 4.3, 69, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1009, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1009, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1009, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1009, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1009, 'Catering'), (1009, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1009, 'Biryani'), (1009, 'Qorma'), (1009, 'Desserts'), (1009, 'Delivery');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1009, 50, 'Delivery', 'Buffet', '7-day Notice');

-- [10] Paracha Pakwan Center (Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1010, 'Paracha Pakwan Center', 'catering', 'Nazimabad', 'Karachi', 'Block 3 pakwan centre offering wedding food such as biryani, qorma, kunna and halwa.', 800, 1700, 'PKR 800-1,700/head (est.)', 4.4, 23, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1010, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1010, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1010, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1010, 'Catering'), (1010, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1010, 'Biryani'), (1010, 'Qorma'), (1010, 'Kunna'), (1010, 'Halwa');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1010, 50, 'Delivery', 'Buffet', '7-day Notice');

-- [11] Ahmed Raza Pakwan Center Korangi (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1011, 'Ahmed Raza Pakwan Center Korangi', 'catering', 'Korangi', 'Karachi', 'Pakwan centre on Korangi No. 5 Road serving Walima and family events.', 800, 1800, 'PKR 800-1,800/head (est.)', 4.7, 42, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1011, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1011, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1011, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1011, 'Catering'), (1011, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1011, 'Biryani'), (1011, 'Qorma'), (1011, 'BBQ'), (1011, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1011, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [12] M.Fayyaz Pakwan Centre (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1012, 'M.Fayyaz Pakwan Centre', 'catering', 'Korangi', 'Karachi', 'Pakwan centre in Sector 50-A offering traditional wedding food.', 750, 1600, 'PKR 750-1,600/head (est.)', 5, 4, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1012, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1012, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1012, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1012, 'Catering'), (1012, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1012, 'Biryani'), (1012, 'Qorma'), (1012, 'BBQ'), (1012, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1012, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [13] Nawab Catering and Pakwan Centre (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1013, 'Nawab Catering and Pakwan Centre', 'catering', 'Korangi', 'Karachi', 'Caterer in Sector 31-D known for deg biryani.', 800, 1700, 'PKR 800-1,700/head (est.)', 4.8, 6, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1013, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1013, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1013, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1013, 'Catering'), (1013, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1013, 'Biryani'), (1013, 'Qorma'), (1013, 'BBQ'), (1013, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1013, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [14] MM Catering & Pakwan Center (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1014, 'MM Catering & Pakwan Center', 'catering', 'Korangi', 'Karachi', 'Catering and pakwan centre on Korangi Crossing Road.', 700, 1500, 'PKR 700-1,500/head (est.)', 5, 1, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1014, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1014, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1014, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1014, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1014, 'Catering'), (1014, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1014, 'Biryani'), (1014, 'Qorma'), (1014, 'BBQ'), (1014, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1014, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [15] Mashallah Pakwan Center (Shehryar Catering) (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1015, 'Mashallah Pakwan Center (Shehryar Catering)', 'catering', 'Korangi', 'Karachi', 'Caterer in Sector 37-A, Landhi (next to Korangi), for weddings and small events.', 750, 1600, 'PKR 750-1,600/head (est.)', 5, 30, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1015, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1015, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1015, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2),
(1015, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1015, 'Catering'), (1015, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1015, 'Biryani'), (1015, 'Qorma'), (1015, 'BBQ'), (1015, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1015, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [16] M.Z Catering & Decoration (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1016, 'M.Z Catering & Decoration', 'catering', 'DHA Defence', 'Karachi', 'Caterer in Badar Commercial, DHA Phase 5, also offering decor.', 1500, 3000, 'PKR 1,500-3,000/head (est.)', 4.6, 30, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1016, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1016, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1016, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1016, 'Catering'), (1016, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1016, 'Biryani'), (1016, 'Qorma'), (1016, 'BBQ'), (1016, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1016, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [17] Chiniot Fresh Food Catering (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1017, 'Chiniot Fresh Food Catering', 'catering', 'DHA Defence', 'Karachi', 'Caterer in DHA Phase 2 known for mutton kunna and biryani.', 1400, 2800, 'PKR 1,400-2,800/head (est.)', 4.8, 80, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1017, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1017, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1017, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1017, 'Catering'), (1017, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1017, 'Biryani'), (1017, 'Qorma'), (1017, 'BBQ'), (1017, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1017, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [18] Ali Caterers and Event Planner (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1018, 'Ali Caterers and Event Planner', 'catering', 'DHA Defence', 'Karachi', 'Caterer and event planner in DHA Phase 6.', 1800, 3500, 'PKR 1,800-3,500/head (est.)', 4.9, 20, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1018, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1018, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1018, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1018, 'Catering'), (1018, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1018, 'Biryani'), (1018, 'Qorma'), (1018, 'BBQ'), (1018, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1018, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [19] World Catering Service (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1019, 'World Catering Service', 'catering', 'DHA Defence', 'Karachi', 'Caterer in DHA Phase 2 for weddings and family events.', 1600, 3200, 'PKR 1,600-3,200/head (est.)', 4.3, 43, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1019, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1019, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1019, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1019, 'Catering'), (1019, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1019, 'Biryani'), (1019, 'Qorma'), (1019, 'BBQ'), (1019, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1019, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [20] Amir Rajput Events & Catering (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1020, 'Amir Rajput Events & Catering', 'catering', 'DHA Defence', 'Karachi', 'Catering and event management in DHA Phase 6.', 1600, 3200, 'PKR 1,600-3,200/head (est.)', 4.7, 84, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1020, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1020, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1020, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2),
(1020, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1020, 'Catering'), (1020, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1020, 'Biryani'), (1020, 'Qorma'), (1020, 'BBQ'), (1020, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1020, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [21] Haji Ali Kitchen (University Road, Gulshan-e-Iqbal Block 13, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1021, 'Haji Ali Kitchen', 'catering', 'University Road, Gulshan-e-Iqbal Block 13', 'Karachi', 'Catering and event planning service with live food stalls.', 1200, 2500, 'PKR 1,200-2,500/head (est.)', 4.1, 86, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1021, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1021, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1021, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1021, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1021, 'Catering'), (1021, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1021, 'Biryani'), (1021, 'Qorma'), (1021, 'BBQ'), (1021, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1021, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [22] Zaika AR Catering Services (Gulshan-e-Iqbal Block 13-C, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1022, 'Zaika AR Catering Services', 'catering', 'Gulshan-e-Iqbal Block 13-C', 'Karachi', 'Caterer for Mehndi, Nikkah and Walima menus.', 1000, 2200, 'PKR 1,000-2,200/head (est.)', 4.8, 47, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1022, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1022, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1022, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2),
(1022, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1022, 'Catering'), (1022, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1022, 'Biryani'), (1022, 'Qorma'), (1022, 'BBQ'), (1022, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1022, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [23] Haji Iqbal Catering Service (Gulshan-e-Iqbal Block 1, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1023, 'Haji Iqbal Catering Service', 'catering', 'Gulshan-e-Iqbal Block 1', 'Karachi', 'Caterer for Walima and family events.', 1100, 2300, 'PKR 1,100-2,300/head (est.)', 4.7, 95, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1023, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1023, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1023, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2),
(1023, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1023, 'Catering'), (1023, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1023, 'Biryani'), (1023, 'Qorma'), (1023, 'BBQ'), (1023, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1023, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [24] Dawat Catering (University Road, Gulshan-e-Iqbal Block 13-C, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1024, 'Dawat Catering', 'catering', 'University Road, Gulshan-e-Iqbal Block 13-C', 'Karachi', 'Caterer on main University Road.', 1000, 2200, 'PKR 1,000-2,200/head (est.)', 5, 5, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1024, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1024, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1024, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1024, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1024, 'Catering'), (1024, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1024, 'Biryani'), (1024, 'Qorma'), (1024, 'BBQ'), (1024, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1024, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [25] Mashallah Catering Pakwan Center (Gulshan-e-Iqbal Block 2, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1025, 'Mashallah Catering Pakwan Center', 'catering', 'Gulshan-e-Iqbal Block 2', 'Karachi', 'Pakwan centre for weddings and events.', 900, 2000, 'PKR 900-2,000/head (est.)', 4.6, 43, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1025, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1025, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1025, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2),
(1025, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1025, 'Catering'), (1025, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1025, 'Biryani'), (1025, 'Qorma'), (1025, 'BBQ'), (1025, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1025, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [26] Kaka B.B.Q & Pakwan Center (Saddar, Jacob Lines, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1026, 'Kaka B.B.Q & Pakwan Center', 'catering', 'Saddar, Jacob Lines', 'Karachi', 'Caterer in the Saddar, Jacob Lines area for weddings and family events.', 900, 1800, 'PKR 900-1,800/head (est.)', 5, 2, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1026, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1026, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1026, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1026, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 3),
(1026, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1026, 'Catering'), (1026, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1026, 'Biryani'), (1026, 'Qorma'), (1026, 'BBQ'), (1026, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1026, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [27] Alnoor Foods & Pakwan Center (Garden West (near Saddar), Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1027, 'Alnoor Foods & Pakwan Center', 'catering', 'Garden West (near Saddar)', 'Karachi', 'Caterer in the Garden West (near Saddar) area for weddings and family events.', 800, 1600, 'PKR 800-1,600/head (est.)', 5, 3, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1027, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1027, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1027, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2),
(1027, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(1027, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1027, 'Catering'), (1027, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1027, 'Biryani'), (1027, 'Qorma'), (1027, 'BBQ'), (1027, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1027, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [28] Lala Biryani and Catering (Saddar, Burns Road, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1028, 'Lala Biryani and Catering', 'catering', 'Saddar, Burns Road', 'Karachi', 'Caterer in the Saddar, Burns Road area for weddings and family events.', 800, 1700, 'PKR 800-1,700/head (est.)', 4.7, 145, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1028, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1028, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1028, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2),
(1028, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 3),
(1028, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1028, 'Catering'), (1028, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1028, 'Biryani'), (1028, 'Qorma'), (1028, 'BBQ'), (1028, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1028, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [29] Smart Caterers (Garden West (near Saddar), Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1029, 'Smart Caterers', 'catering', 'Garden West (near Saddar)', 'Karachi', 'Caterer in the Garden West (near Saddar) area for weddings and family events.', 800, 1700, 'PKR 800-1,700/head (est.)', 3.9, 51, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1029, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1029, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1029, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1029, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 3),
(1029, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1029, 'Catering'), (1029, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1029, 'Biryani'), (1029, 'Qorma'), (1029, 'BBQ'), (1029, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1029, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [30] Tawakkal Kitchen (Soldier Bazaar (near Saddar), Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1030, 'Tawakkal Kitchen', 'catering', 'Soldier Bazaar (near Saddar)', 'Karachi', 'Caterer in the Soldier Bazaar (near Saddar) area for weddings and family events.', 800, 1600, 'PKR 800-1,600/head (est.)', 4, 4, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1030, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1030, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1030, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2),
(1030, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 3),
(1030, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1030, 'Catering'), (1030, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1030, 'Biryani'), (1030, 'Qorma'), (1030, 'BBQ'), (1030, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1030, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [31] Zam Zam Caterers (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1031, 'Zam Zam Caterers', 'catering', 'Tariq Road, PECHS', 'Karachi', 'Caterer in the Tariq Road, PECHS area for weddings and family events.', 1100, 2200, 'PKR 1,100-2,200/head (est.)', 5, 3, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1031, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1031, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1031, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1031, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3),
(1031, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1031, 'Catering'), (1031, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1031, 'Biryani'), (1031, 'Qorma'), (1031, 'BBQ'), (1031, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1031, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [32] Haji Mir Catering & Event Planners (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1032, 'Haji Mir Catering & Event Planners', 'catering', 'Tariq Road, PECHS', 'Karachi', 'Caterer in the Tariq Road, PECHS area for weddings and family events.', 1200, 2400, 'PKR 1,200-2,400/head (est.)', 5, 8, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1032, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1032, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1032, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2),
(1032, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 3),
(1032, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1032, 'Catering'), (1032, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1032, 'Biryani'), (1032, 'Qorma'), (1032, 'BBQ'), (1032, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1032, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [33] Amma Catering (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1033, 'Amma Catering', 'catering', 'Tariq Road, PECHS', 'Karachi', 'Caterer in the Tariq Road, PECHS area for weddings and family events.', 1000, 2000, 'PKR 1,000-2,000/head (est.)', 5, 3, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1033, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1033, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1033, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2),
(1033, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(1033, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1033, 'Catering'), (1033, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1033, 'Biryani'), (1033, 'Qorma'), (1033, 'BBQ'), (1033, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1033, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [34] Bin Qasim Kitchen (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1034, 'Bin Qasim Kitchen', 'catering', 'Tariq Road, PECHS', 'Karachi', 'Caterer in the Tariq Road, PECHS area for weddings and family events.', 900, 1900, 'PKR 900-1,900/head (est.)', 4.2, 66, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1034, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1034, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1034, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1034, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1034, 'Catering'), (1034, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1034, 'Biryani'), (1034, 'Qorma'), (1034, 'BBQ'), (1034, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1034, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [35] Maqsood Memon's Catering (Jamshed Quarters, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1035, 'Maqsood Memon\'s Catering', 'catering', 'Jamshed Quarters', 'Karachi', 'Caterer in the Jamshed Quarters area for weddings and family events.', 1100, 2300, 'PKR 1,100-2,300/head (est.)', 4.6, 77, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1035, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1035, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1035, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2),
(1035, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1035, 'Catering'), (1035, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1035, 'Biryani'), (1035, 'Qorma'), (1035, 'BBQ'), (1035, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1035, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [36] Dhoraji Kitchen (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1036, 'Dhoraji Kitchen', 'catering', 'Clifton', 'Karachi', 'Caterer in the Clifton area for weddings and family events.', 1500, 3000, 'PKR 1,500-3,000/head (est.)', 5, 2, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1036, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1036, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1036, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1036, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1036, 'Catering'), (1036, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1036, 'Biryani'), (1036, 'Qorma'), (1036, 'BBQ'), (1036, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1036, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [37] Dedication Events and Kitchen (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1037, 'Dedication Events and Kitchen', 'catering', 'Clifton', 'Karachi', 'Caterer in the Clifton area for weddings and family events.', 1600, 3200, 'PKR 1,600-3,200/head (est.)', 4.6, 7, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1037, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1037, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1037, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2),
(1037, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1037, 'Catering'), (1037, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1037, 'Biryani'), (1037, 'Qorma'), (1037, 'BBQ'), (1037, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1037, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [38] Manzoor Sons Caterers (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1038, 'Manzoor Sons Caterers', 'catering', 'Clifton', 'Karachi', 'Caterer in the Clifton area for weddings and family events.', 1800, 3500, 'PKR 1,800-3,500/head (est.)', 4.8, 6, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1038, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1038, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1038, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2),
(1038, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1038, 'Catering'), (1038, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1038, 'Biryani'), (1038, 'Qorma'), (1038, 'BBQ'), (1038, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1038, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [39] M. Akhter Biryani & Catering (Delhi Colony, Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1039, 'M. Akhter Biryani & Catering', 'catering', 'Delhi Colony, Clifton', 'Karachi', 'Caterer in the Delhi Colony, Clifton area for weddings and family events.', 1000, 2200, 'PKR 1,000-2,200/head (est.)', 4.4, 216, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1039, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1039, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1039, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1039, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1039, 'Catering'), (1039, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1039, 'Biryani'), (1039, 'Qorma'), (1039, 'BBQ'), (1039, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1039, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [40] Haji Caterers & Decorators (Frere Town (near Clifton), Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1040, 'Haji Caterers & Decorators', 'catering', 'Frere Town (near Clifton)', 'Karachi', 'Caterer in the Frere Town (near Clifton) area for weddings and family events.', 1500, 2800, 'PKR 1,500-2,800/head (est.)', 4.8, 5, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1040, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1040, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1040, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1040, 'Catering'), (1040, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1040, 'Biryani'), (1040, 'Qorma'), (1040, 'BBQ'), (1040, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1040, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [41] FA Pakwan & Caterers (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1041, 'FA Pakwan & Caterers', 'catering', 'Gulshan-e-Iqbal', 'Karachi', 'Caterer in the Gulshan-e-Iqbal area for weddings and family events.', 900, 2000, 'PKR 900-2,000/head (est.)', 4, 4, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1041, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1041, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1041, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1041, 'Catering'), (1041, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1041, 'Biryani'), (1041, 'Qorma'), (1041, 'BBQ'), (1041, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1041, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [42] Ahmed Pakwan (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1042, 'Ahmed Pakwan', 'catering', 'Gulshan-e-Iqbal', 'Karachi', 'Caterer in the Gulshan-e-Iqbal area for weddings and family events.', 900, 1800, 'PKR 900-1,800/head (est.)', 4.8, 5, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1042, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1042, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1042, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1042, 'Catering'), (1042, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1042, 'Biryani'), (1042, 'Qorma'), (1042, 'BBQ'), (1042, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1042, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [43] ThePakwaan.pk (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1043, 'ThePakwaan.pk', 'catering', 'Gulshan-e-Iqbal', 'Karachi', 'Caterer in the Gulshan-e-Iqbal area for weddings and family events.', 900, 1900, 'PKR 900-1,900/head (est.)', 5, 1, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1043, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1043, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1043, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1043, 'Catering'), (1043, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1043, 'Biryani'), (1043, 'Qorma'), (1043, 'BBQ'), (1043, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1043, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [44] Ahaan Catering & Pakwan Center (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1044, 'Ahaan Catering & Pakwan Center', 'catering', 'Gulshan-e-Iqbal', 'Karachi', 'Caterer in the Gulshan-e-Iqbal area for weddings and family events.', 900, 1900, 'PKR 900-1,900/head (est.)', 5, 1, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1044, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1044, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1044, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1044, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1044, 'Catering'), (1044, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1044, 'Biryani'), (1044, 'Qorma'), (1044, 'BBQ'), (1044, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1044, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [45] Hot Pot Pakwan Center (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1045, 'Hot Pot Pakwan Center', 'catering', 'Gulshan-e-Iqbal', 'Karachi', 'Caterer in the Gulshan-e-Iqbal area for weddings and family events.', 800, 1700, 'PKR 800-1,700/head (est.)', 3.7, 24, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1045, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1045, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1045, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2),
(1045, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1045, 'Catering'), (1045, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1045, 'Biryani'), (1045, 'Qorma'), (1045, 'BBQ'), (1045, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1045, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [46] Pakeeza Pakwan Center (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1046, 'Pakeeza Pakwan Center', 'catering', 'Federal B Area', 'Karachi', 'Caterer in the Federal B Area area for weddings and family events.', 1000, 2200, 'PKR 1,000-2,200/head (est.)', 4.3, 664, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1046, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1046, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1046, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1046, 'Catering'), (1046, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1046, 'Biryani'), (1046, 'Qorma'), (1046, 'BBQ'), (1046, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1046, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [47] Alkaram Pakwan and Catering Service (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1047, 'Alkaram Pakwan and Catering Service', 'catering', 'Federal B Area', 'Karachi', 'Caterer in the Federal B Area area for weddings and family events.', 800, 1700, 'PKR 800-1,700/head (est.)', 4.1, 234, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1047, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1047, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1047, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1047, 'Catering'), (1047, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1047, 'Biryani'), (1047, 'Qorma'), (1047, 'BBQ'), (1047, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1047, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [48] Hassan Pakwan Center (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1048, 'Hassan Pakwan Center', 'catering', 'Federal B Area', 'Karachi', 'Caterer in the Federal B Area area for weddings and family events.', 800, 1700, 'PKR 800-1,700/head (est.)', 4.8, 22, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1048, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1048, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1048, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1048, 'Catering'), (1048, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1048, 'Biryani'), (1048, 'Qorma'), (1048, 'BBQ'), (1048, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1048, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [49] Dehli Pakwan Center Since 1988 (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1049, 'Dehli Pakwan Center Since 1988', 'catering', 'Federal B Area', 'Karachi', 'Caterer in the Federal B Area area for weddings and family events.', 900, 2000, 'PKR 900-2,000/head (est.)', 4.9, 59, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1049, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1049, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1049, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1049, 'Catering'), (1049, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1049, 'Biryani'), (1049, 'Qorma'), (1049, 'BBQ'), (1049, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1049, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [50] HB Caterers and Pakwan Center (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1050, 'HB Caterers and Pakwan Center', 'catering', 'Federal B Area', 'Karachi', 'Caterer in the Federal B Area area for weddings and family events.', 900, 1900, 'PKR 900-1,900/head (est.)', 4.8, 12, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1050, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1050, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1050, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2),
(1050, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1050, 'Catering'), (1050, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1050, 'Biryani'), (1050, 'Qorma'), (1050, 'BBQ'), (1050, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1050, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [51] Shakeel Pakwan (Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1051, 'Shakeel Pakwan', 'catering', 'Malir', 'Karachi', 'Caterer in the Malir area for weddings and family events.', 900, 1900, 'PKR 900-1,900/head (est.)', 4.3, 212, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1051, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1051, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1051, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1051, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1051, 'Catering'), (1051, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1051, 'Biryani'), (1051, 'Qorma'), (1051, 'BBQ'), (1051, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1051, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [52] Haji Qamar Pakwan House (Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1052, 'Haji Qamar Pakwan House', 'catering', 'Malir', 'Karachi', 'Caterer in the Malir area for weddings and family events.', 750, 1600, 'PKR 750-1,600/head (est.)', 5, 19, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1052, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1052, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1052, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2),
(1052, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1052, 'Catering'), (1052, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1052, 'Biryani'), (1052, 'Qorma'), (1052, 'BBQ'), (1052, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1052, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [53] Rehan Pakwan (Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1053, 'Rehan Pakwan', 'catering', 'Malir', 'Karachi', 'Caterer in the Malir area for weddings and family events.', 700, 1500, 'PKR 700-1,500/head (est.)', 5, 1, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1053, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1053, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1053, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2),
(1053, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1053, 'Catering'), (1053, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1053, 'Biryani'), (1053, 'Qorma'), (1053, 'BBQ'), (1053, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1053, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [54] Warsi Pakwan Center (Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1054, 'Warsi Pakwan Center', 'catering', 'Malir', 'Karachi', 'Caterer in the Malir area for weddings and family events.', 700, 1500, 'PKR 700-1,500/head (est.)', 4.6, 5, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1054, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1054, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1054, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1054, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1054, 'Catering'), (1054, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1054, 'Biryani'), (1054, 'Qorma'), (1054, 'BBQ'), (1054, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1054, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [55] Shazil Pakwan (Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1055, 'Shazil Pakwan', 'catering', 'Malir', 'Karachi', 'Caterer in the Malir area for weddings and family events.', 700, 1400, 'PKR 700-1,400/head (est.)', 2.5, 2, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1055, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1055, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1055, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2),
(1055, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1055, 'Catering'), (1055, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1055, 'Biryani'), (1055, 'Qorma'), (1055, 'BBQ'), (1055, 'Desserts');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1055, 50, 'On-site & Delivery', 'Buffet', '7-day Notice');

-- [56] Abbas Catering Service (Block 4A, Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1056, 'Abbas Catering Service', 'catering', 'Block 4A, Gulshan-e-Iqbal', 'Karachi', 'Caterer on Arshad Sabri Road serving biryani, live karahi, BBQ, and dessert counters for weddings.', 1250, 2400, 'From PKR 1,250/head', 4.7, 145, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1056, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1056, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1056, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1056, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1056, 'Catering'), (1056, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1056, 'Live BBQ Counter'), (1056, 'Buffet Service'), (1056, 'Crockery Included'), (1056, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1056, 100, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [57] Lazeez Catering (Adamjee Nagar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1057, 'Lazeez Catering', 'catering', 'Adamjee Nagar', 'Karachi', 'Full-menu wedding caterer offering starters, mains, live tandoor, and dessert stations.', 1799, 3200, 'From PKR 1,799/head', 4.8, 192, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1057, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1057, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1057, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1057, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3),
(1057, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1057, 'Catering'), (1057, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1057, 'Live BBQ Counter'), (1057, 'Buffet Service'), (1057, 'Crockery Included'), (1057, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1057, 100, 'On-site & Delivery', 'Both Available', '10-day Notice');

-- [58] Aayat Catering Services (Block 1, Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1058, 'Aayat Catering Services', 'catering', 'Block 1, Gulshan-e-Iqbal', 'Karachi', 'Pakistani and Continental caterer providing food tasting, crockery, and buffet service.', 2000, 3600, 'From PKR 2,000/head', 4.7, 118, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1058, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1058, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1058, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2),
(1058, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 3),
(1058, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1058, 'Catering'), (1058, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1058, 'Live BBQ Counter'), (1058, 'Buffet Service'), (1058, 'Crockery Included'), (1058, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1058, 100, 'On-site Service', 'Buffet Service', '7-day Notice');

-- [59] Hanif Rajput Caterers (Kashmir Road, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1059, 'Hanif Rajput Caterers', 'catering', 'Kashmir Road', 'Karachi', 'Legacy Karachi caterer offering customizable wedding menus, live stations, and trained staff.', 850, 2100, 'From PKR 850/head', 4.8, 540, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1059, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1059, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1059, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2),
(1059, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1059, 'Catering'), (1059, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1059, 'Live BBQ Counter'), (1059, 'Buffet Service'), (1059, 'Crockery Included'), (1059, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1059, 150, 'On-site & Delivery', 'Both Available', '14-day Notice');

-- [60] Creative Bites Catering (Dhoraji, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1060, 'Creative Bites Catering', 'catering', 'Dhoraji', 'Karachi', 'Event caterer near Rangoonwala Hall serving BBQ, rice platters, and plated/buffet options.', 1100, 2250, 'From PKR 1,100/head', 4.6, 87, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1060, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1060, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1060, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 2),
(1060, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1060, 'Catering'), (1060, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1060, 'Live BBQ Counter'), (1060, 'Buffet Service'), (1060, 'Crockery Included'), (1060, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1060, 80, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [61] Food Bar by VMP (DHA Phase 5, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1061, 'Food Bar by VMP', 'catering', 'DHA Phase 5', 'Karachi', 'Modern catering team for intimate Nikkah dinners, bridal showers, and upscale receptions.', 2200, 4200, 'From PKR 2,200/head', 4.9, 104, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1061, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1061, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 1),
(1061, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1061, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1061, 'Catering'), (1061, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1061, 'Live BBQ Counter'), (1061, 'Buffet Service'), (1061, 'Crockery Included'), (1061, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1061, 50, 'On-site Service', 'Live Stations', '10-day Notice');

-- [62] Shinwari Caterers (Gulshan-e-Maymar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1062, 'Shinwari Caterers', 'catering', 'Gulshan-e-Maymar', 'Karachi', 'Super Highway caterer specializing in karahi, tikka, Pulao, and large-gathering setups.', 950, 1950, 'From PKR 950/head', 4.6, 95, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1062, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(1062, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1062, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2),
(1062, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1062, 'Catering'), (1062, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1062, 'Live BBQ Counter'), (1062, 'Buffet Service'), (1062, 'Crockery Included'), (1062, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1062, 150, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [63] Caterings n Co. (Bahadurabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1063, 'Caterings n Co.', 'catering', 'Bahadurabad', 'Karachi', 'Bahadurabad catering brand focused on presentation, live grills, and custom wedding menus.', 1600, 3100, 'From PKR 1,600/head', 4.8, 136, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1063, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1063, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1063, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1063, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1063, 'Catering'), (1063, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1063, 'Live BBQ Counter'), (1063, 'Buffet Service'), (1063, 'Crockery Included'), (1063, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1063, 100, 'On-site Service', 'Both Available', '10-day Notice');

-- [64] Catering by Muntaha (PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1064, 'Catering by Muntaha', 'catering', 'PECHS', 'Karachi', 'Boutique wedding caterer known for homestyle-meets-banquet flavors and attentive table service.', 1450, 2800, 'From PKR 1,450/head', 5, 26, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1064, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1064, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1064, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1064, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3),
(1064, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1064, 'Catering'), (1064, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1064, 'Live BBQ Counter'), (1064, 'Buffet Service'), (1064, 'Crockery Included'), (1064, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1064, 75, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [65] Absar Plates (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1065, 'Absar Plates', 'catering', 'Clifton', 'Karachi', 'Clifton caterer offering Continental platters, BBQ counters, and dessert bars for receptions.', 1950, 3800, 'From PKR 1,950/head', 4.9, 68, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1065, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1065, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1065, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2),
(1065, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 3),
(1065, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1065, 'Catering'), (1065, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1065, 'Live BBQ Counter'), (1065, 'Buffet Service'), (1065, 'Crockery Included'), (1065, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1065, 80, 'On-site Service', 'Both Available', '10-day Notice');

-- [66] Ronaq Events & Kitchen (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1066, 'Ronaq Events & Kitchen', 'catering', 'North Nazimabad', 'Karachi', 'North Nazimabad catering and event crew handling Mehndi chaat counters and Walima buffets.', 1050, 2150, 'From PKR 1,050/head', 4.7, 112, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1066, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1066, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1066, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2),
(1066, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1066, 'Catering'), (1066, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1066, 'Live BBQ Counter'), (1066, 'Buffet Service'), (1066, 'Crockery Included'), (1066, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1066, 100, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [67] Zaiqa-e-Karachi Caterers (Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1067, 'Zaiqa-e-Karachi Caterers', 'catering', 'Nazimabad', 'Karachi', 'Traditional wedding caterer serving Sindhi/Bombay biryani, zarda, and live naan stations.', 800, 1750, 'From PKR 800/head', 4.6, 164, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1067, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1067, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1067, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 2),
(1067, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1067, 'Catering'), (1067, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1067, 'Live BBQ Counter'), (1067, 'Buffet Service'), (1067, 'Crockery Included'), (1067, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1067, 150, 'On-site & Delivery', 'Buffet Service', '5-day Notice');

-- [68] Malir Dastarkhwan Catering (Malir Cantt, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1068, 'Malir Dastarkhwan Catering', 'catering', 'Malir Cantt', 'Karachi', 'Cantonment and Malir caterer delivering reliable BBQ, seekh kabab, and family feast menus.', 980, 2000, 'From PKR 980/head', 4.7, 89, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1068, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1068, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 1),
(1068, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1068, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1068, 'Catering'), (1068, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1068, 'Live BBQ Counter'), (1068, 'Buffet Service'), (1068, 'Crockery Included'), (1068, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1068, 100, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [69] Korangi Royal Kitchen (Korangi Industrial Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1069, 'Korangi Royal Kitchen', 'catering', 'Korangi Industrial Area', 'Karachi', 'High-volume catering kitchen serving marquees across Korangi, Landhi, and Shah Faisal.', 780, 1650, 'From PKR 780/head', 4.5, 121, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1069, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(1069, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 1),
(1069, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 2),
(1069, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1069, 'Catering'), (1069, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1069, 'Live BBQ Counter'), (1069, 'Buffet Service'), (1069, 'Crockery Included'), (1069, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1069, 200, 'On-site & Delivery', 'Buffet Service', '5-day Notice');

-- [70] Saffron & Ember Events (DHA Phase 6, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1070, 'Saffron & Ember Events', 'catering', 'DHA Phase 6', 'Karachi', 'Contemporary caterer with live shawarma, steak/grill stations, and fusion dessert tables.', 2400, 4500, 'From PKR 2,400/head', 4.9, 73, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1070, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1070, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1070, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1070, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1070, 'Catering'), (1070, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1070, 'Live BBQ Counter'), (1070, 'Buffet Service'), (1070, 'Crockery Included'), (1070, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1070, 60, 'On-site Service', 'Live Stations', '14-day Notice');

-- [71] Mehfil-e-Khana Caterers (Scheme 33, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1071, 'Mehfil-e-Khana Caterers', 'catering', 'Scheme 33', 'Karachi', 'Scheme 33 caterer suited for farmhouse Mehndis and large community Walima dinners.', 920, 1900, 'From PKR 920/head', 4.6, 108, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1071, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', TRUE, 0),
(1071, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 1),
(1071, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 2),
(1071, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 3),
(1071, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1071, 'Catering'), (1071, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1071, 'Live BBQ Counter'), (1071, 'Buffet Service'), (1071, 'Crockery Included'), (1071, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1071, 150, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [72] Saddar Heritage Caterers (Saddar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1072, 'Saddar Heritage Caterers', 'catering', 'Saddar', 'Karachi', 'Downtown Karachi caterer offering classic Mughlai dishes, korma, and waiter-assisted buffets.', 1150, 2300, 'From PKR 1,150/head', 4.7, 143, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1072, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', TRUE, 0),
(1072, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', FALSE, 1),
(1072, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 2),
(1072, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 3),
(1072, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1072, 'Catering'), (1072, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1072, 'Live BBQ Counter'), (1072, 'Buffet Service'), (1072, 'Crockery Included'), (1072, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1072, 100, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [73] Johar Feast & Co. (Gulistan-e-Johar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1073, 'Johar Feast & Co.', 'catering', 'Gulistan-e-Johar', 'Karachi', 'Gulistan-e-Johar caterer offering customizable one-dish and multi-course wedding packages.', 1050, 2200, 'From PKR 1,050/head', 4.7, 97, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1073, 'https://marcem.com.pk/wp-content/uploads/2026/09/Buffet-catering-1.webp', TRUE, 0),
(1073, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', FALSE, 1),
(1073, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 2),
(1073, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1073, 'Catering'), (1073, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1073, 'Live BBQ Counter'), (1073, 'Buffet Service'), (1073, 'Crockery Included'), (1073, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1073, 100, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [74] Tariq Road Culinary Hub (Tariq Road, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1074, 'Tariq Road Culinary Hub', 'catering', 'Tariq Road', 'Karachi', 'Event caterer serving bridal lunches, Dholki platters, and full-scale marquee dinners.', 1350, 2650, 'From PKR 1,350/head', 4.8, 84, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1074, 'https://marcem.com.pk/wp-content/uploads/2026/09/Wedding-catering-2.webp', TRUE, 0),
(1074, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', FALSE, 1),
(1074, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 2),
(1074, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1074, 'Catering'), (1074, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1074, 'Live BBQ Counter'), (1074, 'Buffet Service'), (1074, 'Crockery Included'), (1074, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1074, 80, 'On-site & Delivery', 'Both Available', '7-day Notice');

-- [75] Bahria Grand Caterers (Bahria Town Karachi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (1075, 'Bahria Grand Caterers', 'catering', 'Bahria Town Karachi', 'Karachi', 'Full-service caterer operating across Bahria Town and M9 corridor with marquee coordination.', 1400, 2900, 'From PKR 1,400/head', 4.8, 115, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(1075, 'https://tandoorirestaurants.pk/wp-content/uploads/2026/09/Live-BBQ-Catering-Feast.jpg', TRUE, 0),
(1075, 'https://images.unsplash.com/photo-1555244162-803834f70033?auto=format&fit=crop&w=1200&q=80', FALSE, 1),
(1075, 'https://res.cloudinary.com/dchqydwi2/image/upload/v1781908342/wedding-wala/vendors/catering/06.jpg', FALSE, 2),
(1075, 'https://marcem.com.pk/wp-content/uploads/2025/08/BBQ-Catering-Used.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (1075, 'Catering'), (1075, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (1075, 'Live BBQ Counter'), (1075, 'Buffet Service'), (1075, 'Crockery Included'), (1075, 'Staff Provided');
INSERT INTO catering_details (vendor_id, min_pax, service_type, buffet_live, staffing_notice) VALUES (1075, 120, 'On-site Service', 'Both Available', '10-day Notice');

COMMIT;

SELECT COUNT(*) AS caterers FROM vendors WHERE category = 'catering';