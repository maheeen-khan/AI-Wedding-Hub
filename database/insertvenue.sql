USE weddingwala;

-- Run the whole file once (lightning icon). If any line fails, run: ROLLBACK;
START TRANSACTION;

-- [1] Marquee One (North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Marquee One', 'venue', 'North Nazimabad', '100-700', 'Karachi', 'Banquet venue on two floors in North Nazimabad with lift access to the upper hall. Guests mention valet parking and a well-managed schedule.', 160000, 240000, 'From PKR 160,000/event', 4.4, 634, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Valet Parking'), (@venue_id, 'Lift'), (@venue_id, 'Dressing Room');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Marquee / Banquet', 100, 700, 120, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Marquee One.', 2);

-- [2] The Grand Marquee (Civil Lines, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('The Grand Marquee', 'venue', 'Civil Lines', '100-1000', 'Karachi', 'Air-conditioned marquee on Fatima Jinnah Road for Mehndi, Barat, Walima and corporate events.', 1800, 2000, 'PKR 1,800-2,000/head', 4.3, 2523, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Marquee', 100, 1000, 100, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at The Grand Marquee.', 2);

-- [3] The Taj Marquee (Shahrah-e-Faisal, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('The Taj Marquee', 'venue', 'Shahrah-e-Faisal', '100-700', 'Karachi', 'Spacious marquee off Shahrah-e-Faisal near Awami Markaz, hosting wedding functions with valet parking.', 1200, 2160, 'PKR 1,200-2,160/head', 4.5, 1304, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Valet Parking'), (@venue_id, 'Security'), (@venue_id, 'Accessible Entrance');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Marquee', 100, 700, 120, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at The Taj Marquee.', 2);

-- [4] The Court Marquee (KDA Scheme 1, Shahrah-e-Faisal, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('The Court Marquee', 'venue', 'KDA Scheme 1, Shahrah-e-Faisal', '100-1000', 'Karachi', 'Marquee on Shahrah-e-Faisal with in-house one-dish menus. Hall charges are listed separately from per-head food rates.', 1100, 2300, 'PKR 1,100-2,300/head', 4.5, 1694, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Stage'), (@venue_id, 'Security');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Marquee', 100, 1000, 300, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at The Court Marquee.', 2);

-- [5] Marhaba Marquee (Nazimabad No. 4, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Marhaba Marquee', 'venue', 'Nazimabad No. 4', '100-700', 'Karachi', 'Wedding and event marquee in Nazimabad for Mehndi, Barat, Walima and private gatherings.', 250000, 375000, 'From PKR 250,000/event', 4.3, 1389, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Power Backup');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Marquee / Banquet', 100, 700, 120, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Marhaba Marquee.', 2);

-- [6] North Marriage Garden (North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('North Marriage Garden', 'venue', 'North Nazimabad', '300-1200', 'Karachi', 'Large banquet hall at Block I on Shahrah-e-Sher Shah Suri for weddings and family gatherings, with a bridal room and valet parking.', 400000, 500000, 'PKR 400,000-500,000/event', 4.4, 1556, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Stage'), (@venue_id, 'AC'), (@venue_id, 'Separate Ladies Entrance');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 300, 1200, 150, 'External Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at North Marriage Garden.', 2);

-- [7] City Lawn (North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('City Lawn', 'venue', 'North Nazimabad', '200-500', 'Karachi', 'Multi-floor wedding hall at Block I on Shahrah-e-Sher Shah Suri with a rotating stage.', 280000, 500000, 'PKR 280,000-500,000/event', 4.3, 995, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Rotating Stage'), (@venue_id, 'Sound System'), (@venue_id, 'AC'), (@venue_id, 'Security');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 500, 100, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at City Lawn.', 2);

-- [8] Golden Garden Banquet (North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Golden Garden Banquet', 'venue', 'North Nazimabad', '200-1000', 'Karachi', 'Two-floor banquet near Sakhi Hassan Chowrangi for weddings and large parties.', 1500, 2200, 'PKR 1,500-2,200/head (est.)', 4.1, 1657, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage and Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 1000, 100, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Golden Garden Banquet.', 2);

-- [9] Darbar Banquet (North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Darbar Banquet', 'venue', 'North Nazimabad', '100-500', 'Karachi', 'Decorated banquet hall in Block N with stage, lighting and sound for weddings and family functions.', 1400, 2000, 'PKR 1,400-2,000/head (est.)', 4.2, 2004, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 100, 500, 60, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Darbar Banquet.', 2);

-- [10] Modern Palace Banquet (North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Modern Palace Banquet', 'venue', 'North Nazimabad', '150-600', 'Karachi', 'Banquet hall in Block J hosting weddings and family events.', 1200, 1800, 'PKR 1,200-1,800/head (est.)', 4.1, 950, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Valet Parking'), (@venue_id, 'Power Backup');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 600, 70, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Modern Palace Banquet.', 2);

-- [11] Atlantis Banquet (Korangi, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Atlantis Banquet', 'venue', 'Korangi', '100-350', 'Karachi', 'Banquet hall on Main Korangi Road for weddings and Walima events.', 1200, 1800, 'PKR 1,200-1,800/head (est.)', 4.2, 1018, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 100, 350, 50, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Atlantis Banquet.', 2);

-- [12] Karachi Banquet Korangi (Korangi, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Karachi Banquet Korangi', 'venue', 'Korangi', '100-300', 'Karachi', 'Banquet hall in Korangi No. 2 for weddings and family functions.', 900, 1500, 'PKR 900-1,500/head (est.)', 4.2, 138, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 100, 300, 60, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Karachi Banquet Korangi.', 2);

-- [13] Al-Ahad Banquet (Korangi, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Al-Ahad Banquet', 'venue', 'Korangi', '100-400', 'Karachi', 'Banquet hall on Korangi Crossing Road hosting Walima and wedding events.', 1100, 1700, 'PKR 1,100-1,700/head (est.)', 4.4, 209, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 100, 400, 40, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Al-Ahad Banquet.', 2);

-- [14] The Prism Banquet (Korangi, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('The Prism Banquet', 'venue', 'Korangi', '150-450', 'Karachi', 'Banquet hall in Sector 49 for weddings, Walima and Nikah.', 1100, 1800, 'PKR 1,100-1,800/head (est.)', 4.3, 176, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 450, 50, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at The Prism Banquet.', 2);

-- [15] Red Rose Banquet (Korangi, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Red Rose Banquet', 'venue', 'Korangi', '100-400', 'Karachi', 'Banquet hall near Coast Guard Chorangi for weddings and Walima.', 800, 1400, 'PKR 800-1,400/head (est.)', 4.2, 211, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 100, 400, 60, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Red Rose Banquet.', 2);

-- [16] Andalusian Banquets (DHA Defence, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Andalusian Banquets', 'venue', 'DHA Defence', '200-800', 'Karachi', 'Large banquet venue in DHA Phase 8 for weddings and big parties.', 2500, 4000, 'PKR 2,500-4,000/head (est.)', 4.4, 2463, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 800, 150, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Andalusian Banquets.', 2);

-- [17] Alhambra Banquet (DHA Defence, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Alhambra Banquet', 'venue', 'DHA Defence', '100-500', 'Karachi', 'Wedding hall in DHA Phase 8.', 2500, 3800, 'PKR 2,500-3,800/head (est.)', 4.5, 173, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 100, 500, 120, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Alhambra Banquet.', 2);

-- [18] Area 51 Banquets & Marquee (DHA Defence, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Area 51 Banquets & Marquee', 'venue', 'DHA Defence', '200-1000', 'Karachi', 'Banquet and marquee venue in DHA Phase 8.', 2200, 3500, 'PKR 2,200-3,500/head (est.)', 4.1, 605, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 1000, 200, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Area 51 Banquets & Marquee.', 2);

-- [19] Redisson Banquet (DHA Defence, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Redisson Banquet', 'venue', 'DHA Defence', '150-700', 'Karachi', 'Banquet hall near KPT Interchange, Defence Phase 1.', 1800, 2800, 'PKR 1,800-2,800/head (est.)', 4.2, 2017, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 700, 150, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Redisson Banquet.', 2);

-- [20] Function Hall - DHA Golf Club (DHA Defence, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Function Hall - DHA Golf Club', 'venue', 'DHA Defence', '200-800', 'Karachi', 'Function halls and lawns at DHA Golf Club, Phase 8.', 2500, 4000, 'PKR 2,500-4,000/head (est.)', 4.3, 471, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 800, 200, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Function Hall - DHA Golf Club.', 2);

-- [21] Banquet de Grande (University Road, Gulistan-e-Johar, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Banquet de Grande', 'venue', 'University Road, Gulistan-e-Johar', '150-800', 'Karachi', 'Banquet hall opposite NED University.', 1400, 2200, 'PKR 1,400-2,200/head (est.)', 4.4, 1861, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 800, 80, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Banquet de Grande.', 2);

-- [22] The Royal Court (University Road, Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('The Royal Court', 'venue', 'University Road, Gulshan-e-Iqbal', '150-500', 'Karachi', 'Two-hall banquet and marquee venue on University Road.', 250000, 300000, 'PKR 250,000-300,000/event', 4.4, 2282, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 500, 80, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at The Royal Court.', 2);

-- [23] Askari Event Palace (University Road, Askari Park, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Askari Event Palace', 'venue', 'University Road, Askari Park', '250-1200', 'Karachi', 'Lawn and banquet venue on main University Road.', 1800, 3000, 'PKR 1,800-3,000/head (est.)', 4.3, 1806, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 250, 1200, 300, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Askari Event Palace.', 2);

-- [24] Regent Banquet (University Road, Gulistan-e-Johar, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Regent Banquet', 'venue', 'University Road, Gulistan-e-Johar', '150-500', 'Karachi', 'Banquet hall opposite Karachi University.', 1200, 1900, 'PKR 1,200-1,900/head (est.)', 4, 722, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 500, 100, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Regent Banquet.', 2);

-- [25] Shadi Qila Banquet (University Road, Gulistan-e-Johar, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Shadi Qila Banquet', 'venue', 'University Road, Gulistan-e-Johar', '150-500', 'Karachi', 'Banquet hall on Qilla Street near Karachi University.', 1200, 1900, 'PKR 1,200-1,900/head (est.)', 4.2, 1827, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 500, 100, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Shadi Qila Banquet.', 2);

-- [26] Falah Ballrooms (Saddar, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Falah Ballrooms', 'venue', 'Saddar', '80-250', 'Karachi', 'Wedding venue in the Saddar area.', 1600, 2600, 'PKR 1,600-2,600/head (est.)', 4.5, 151, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 80, 250, 40, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Falah Ballrooms.', 2);

-- [27] Marine Banquet (Saddar, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Marine Banquet', 'venue', 'Saddar', '100-400', 'Karachi', 'Wedding venue in the Saddar area.', 1400, 2200, 'PKR 1,400-2,200/head (est.)', 3.8, 118, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 100, 400, 30, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Marine Banquet.', 2);

-- [28] Barzaan Banquet (Saddar, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Barzaan Banquet', 'venue', 'Saddar', '200-800', 'Karachi', 'Wedding venue in the Saddar area.', 1200, 2000, 'PKR 1,200-2,000/head (est.)', 4.1, 155, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 800, 50, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Barzaan Banquet.', 2);

-- [29] Jinnah Lawn (Saddar, M.A. Jinnah Road, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Jinnah Lawn', 'venue', 'Saddar, M.A. Jinnah Road', '200-800', 'Karachi', 'Wedding venue in the Saddar, M.A. Jinnah Road area.', 900, 1600, 'PKR 900-1,600/head (est.)', 3.6, 786, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 800, 60, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Jinnah Lawn.', 2);

-- [30] Metropole Lawn (Civil Lines (near Saddar), Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Metropole Lawn', 'venue', 'Civil Lines (near Saddar)', '200-800', 'Karachi', 'Wedding venue in the Civil Lines (near Saddar) area.', 1500, 2500, 'PKR 1,500-2,500/head (est.)', 4.1, 514, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 800, 200, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Metropole Lawn.', 2);

-- [31] The Luxor (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('The Luxor', 'venue', 'Tariq Road, PECHS', '100-400', 'Karachi', 'Wedding venue in the Tariq Road, PECHS area.', 1800, 2800, 'PKR 1,800-2,800/head (est.)', 4.5, 133, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 100, 400, 30, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at The Luxor.', 2);

-- [32] P Banquet (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('P Banquet', 'venue', 'Tariq Road, PECHS', '150-500', 'Karachi', 'Wedding venue in the Tariq Road, PECHS area.', 1400, 2200, 'PKR 1,400-2,200/head (est.)', 4.4, 329, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 500, 80, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at P Banquet.', 2);

-- [33] The Liberty Ballroom (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('The Liberty Ballroom', 'venue', 'Tariq Road, PECHS', '80-250', 'Karachi', 'Wedding venue in the Tariq Road, PECHS area.', 1500, 2400, 'PKR 1,500-2,400/head (est.)', 4.2, 186, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 80, 250, 40, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at The Liberty Ballroom.', 2);

-- [34] The Mansion (Shahrah-e-Faisal, PECHS, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('The Mansion', 'venue', 'Shahrah-e-Faisal, PECHS', '250-1000', 'Karachi', 'Wedding venue in the Shahrah-e-Faisal, PECHS area.', 2500, 4000, 'PKR 2,500-4,000/head (est.)', 4.5, 1686, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 250, 1000, 200, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at The Mansion.', 2);

-- [35] Courtyard Venues (Alamgir Road (near Tariq Road), Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Courtyard Venues', 'venue', 'Alamgir Road (near Tariq Road)', '200-700', 'Karachi', 'Wedding venue in the Alamgir Road (near Tariq Road) area.', 2000, 3200, 'PKR 2,000-3,200/head (est.)', 4.5, 2257, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 700, 80, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Courtyard Venues.', 2);

-- [36] RT Royale (Clifton, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('RT Royale', 'venue', 'Clifton', '150-600', 'Karachi', 'Wedding venue in the Clifton area.', 3000, 4800, 'PKR 3,000-4,800/head (est.)', 4.7, 540, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 600, 100, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at RT Royale.', 2);

-- [37] The Clifton Marquee (Clifton, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('The Clifton Marquee', 'venue', 'Clifton', '100-250', 'Karachi', 'Wedding venue in the Clifton area.', 2800, 4500, 'PKR 2,800-4,500/head (est.)', 4.4, 961, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 100, 250, 60, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at The Clifton Marquee.', 2);

-- [38] The Palm Banquet (Clifton, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('The Palm Banquet', 'venue', 'Clifton', '150-600', 'Karachi', 'Wedding venue in the Clifton area.', 2000, 3200, 'PKR 2,000-3,200/head (est.)', 4.4, 1254, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 600, 200, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at The Palm Banquet.', 2);

-- [39] Ballroom 19 (Clifton, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Ballroom 19', 'venue', 'Clifton', '80-300', 'Karachi', 'Wedding venue in the Clifton area.', 3200, 5000, 'PKR 3,200-5,000/head (est.)', 4.7, 496, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 80, 300, 80, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Ballroom 19.', 2);

-- [40] Avenue 105 (Clifton, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Avenue 105', 'venue', 'Clifton', '100-350', 'Karachi', 'Wedding venue in the Clifton area.', 2500, 4000, 'PKR 2,500-4,000/head (est.)', 4.4, 347, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 100, 350, 60, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Avenue 105.', 2);

-- [41] Divine Banquet (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Divine Banquet', 'venue', 'Gulshan-e-Iqbal', '150-500', 'Karachi', 'Wedding venue in the Gulshan-e-Iqbal area.', 1400, 2200, 'PKR 1,400-2,200/head (est.)', 4.3, 578, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 500, 80, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Divine Banquet.', 2);

-- [42] Hilton Grand Banquet (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Hilton Grand Banquet', 'venue', 'Gulshan-e-Iqbal', '150-500', 'Karachi', 'Wedding venue in the Gulshan-e-Iqbal area.', 1500, 2400, 'PKR 1,500-2,400/head (est.)', 4.4, 1000, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 500, 60, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Hilton Grand Banquet.', 2);

-- [43] Four Seasons Banquet Hall (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Four Seasons Banquet Hall', 'venue', 'Gulshan-e-Iqbal', '200-900', 'Karachi', 'Wedding venue in the Gulshan-e-Iqbal area.', 2000, 3200, 'PKR 2,000-3,200/head (est.)', 4.4, 4599, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 900, 200, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Four Seasons Banquet Hall.', 2);

-- [44] Fairmont Banquet (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Fairmont Banquet', 'venue', 'Gulshan-e-Iqbal', '150-400', 'Karachi', 'Wedding venue in the Gulshan-e-Iqbal area.', 1300, 2000, 'PKR 1,300-2,000/head (est.)', 4.2, 1195, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 400, 60, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Fairmont Banquet.', 2);

-- [45] Aura Banquet Hall (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Aura Banquet Hall', 'venue', 'Gulshan-e-Iqbal', '150-450', 'Karachi', 'Wedding venue in the Gulshan-e-Iqbal area.', 1100, 1800, 'PKR 1,100-1,800/head (est.)', 3.8, 96, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 450, 50, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Aura Banquet Hall.', 2);

-- [46] Crystal Banquet (Federal B Area, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Crystal Banquet', 'venue', 'Federal B Area', '150-500', 'Karachi', 'Wedding venue in the Federal B Area area.', 1200, 1900, 'PKR 1,200-1,900/head (est.)', 4.2, 929, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 500, 60, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Crystal Banquet.', 2);

-- [47] Dream Heaven Banquet (Federal B Area, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Dream Heaven Banquet', 'venue', 'Federal B Area', '150-500', 'Karachi', 'Wedding venue in the Federal B Area area.', 1000, 1600, 'PKR 1,000-1,600/head (est.)', 3.9, 564, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 500, 60, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Dream Heaven Banquet.', 2);

-- [48] Venetian Banquet (Federal B Area, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Venetian Banquet', 'venue', 'Federal B Area', '200-600', 'Karachi', 'Wedding venue in the Federal B Area area.', 1400, 2200, 'PKR 1,400-2,200/head (est.)', 4.2, 875, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 600, 80, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Venetian Banquet.', 2);

-- [49] Al Misbah Banquet (Federal B Area, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Al Misbah Banquet', 'venue', 'Federal B Area', '200-600', 'Karachi', 'Wedding venue in the Federal B Area area.', 1100, 1800, 'PKR 1,100-1,800/head (est.)', 4.1, 797, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 600, 30, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Al Misbah Banquet.', 2);

-- [50] Signature Banquet (Federal B Area, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Signature Banquet', 'venue', 'Federal B Area', '80-200', 'Karachi', 'Wedding venue in the Federal B Area area.', 900, 1500, 'PKR 900-1,500/head (est.)', 4.1, 131, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 80, 200, 40, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Signature Banquet.', 2);

-- [51] Royal Banquet (Malir, National Highway, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Royal Banquet', 'venue', 'Malir, National Highway', '150-400', 'Karachi', 'Wedding venue in the Malir, National Highway area.', 900, 1600, 'PKR 900-1,600/head (est.)', 4.1, 1120, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 400, 100, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Royal Banquet.', 2);

-- [52] Comfort Banquet (Malir, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Comfort Banquet', 'venue', 'Malir', '150-500', 'Karachi', 'Wedding venue in the Malir area.', 800, 1400, 'PKR 800-1,400/head (est.)', 4.4, 82, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 500, 150, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Comfort Banquet.', 2);

-- [53] Rumi Banquet Hall (Malir, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Rumi Banquet Hall', 'venue', 'Malir', '100-300', 'Karachi', 'Wedding venue in the Malir area.', 800, 1300, 'PKR 800-1,300/head (est.)', 4.4, 8, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 100, 300, 30, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Rumi Banquet Hall.', 2);

-- [54] FC Marriage Banquet & Lawn (Malir Halt, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('FC Marriage Banquet & Lawn', 'venue', 'Malir Halt', '150-600', 'Karachi', 'Wedding venue in the Malir Halt area.', 900, 1500, 'PKR 900-1,500/head (est.)', 4, 470, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 600, 200, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at FC Marriage Banquet & Lawn.', 2);

-- [55] Serena Marquee (Malir, National Highway, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Serena Marquee', 'venue', 'Malir, National Highway', '200-700', 'Karachi', 'Wedding venue in the Malir, National Highway area.', 900, 1600, 'PKR 900-1,600/head (est.)', 4.2, 183, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'AC'), (@venue_id, 'Stage'), (@venue_id, 'Lighting'), (@venue_id, 'Sound System'), (@venue_id, 'Parking');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 700, 150, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Serena Marquee.', 2);

-- [56] Sunset Club Banquet Hall (North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Sunset Club Banquet Hall', 'venue', 'North Nazimabad', '150-700', 'Karachi', 'Banquet hall in North Nazimabad with indoor seating, stage lighting, and valet support for weddings and receptions.', 270000, 480000, 'From PKR 270,000/event', 4.2, 547, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 700, 120, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Sunset Club Banquet Hall.', 2);

-- [57] Grand Imperial Banquet (Block 4, Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Grand Imperial Banquet', 'venue', 'Block 4, Gulshan-e-Iqbal', '200-900', 'Karachi', 'Spacious banquet venue on Shahra-e-Attar Road suited for Barat and Walima ceremonies.', 650000, 1200000, 'From PKR 650,000/event', 4.2, 366, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Marquee / Banquet', 200, 900, 180, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Grand Imperial Banquet.', 2);

-- [58] King Gold Marriage Hall (Gulistan-e-Johar, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('King Gold Marriage Hall', 'venue', 'Gulistan-e-Johar', '120-550', 'Karachi', 'Family-friendly marriage hall near Malir Cantt Road offering practical packages for Mehndi and Barat.', 220000, 380000, 'From PKR 220,000/event', 4.2, 167, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Marriage Hall', 120, 550, 80, 'External Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at King Gold Marriage Hall.', 2);

-- [59] Majestic Banquet (Main Nursery, Shahrah-e-Faisal, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Majestic Banquet', 'venue', 'Main Nursery, Shahrah-e-Faisal', '150-650', 'Karachi', 'Central banquet venue near Nursery with lift access, bridal suite, and flexible event timings.', 250000, 450000, 'From PKR 250,000/event', 4.2, 300, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 650, 100, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Majestic Banquet.', 2);

-- [60] Eshaal Gold Banquet (Darwaish Colony, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Eshaal Gold Banquet', 'venue', 'Darwaish Colony', '250-1100', 'Karachi', 'Large-scale banquet hall for high-guest-count receptions with parking assistance and backup power.', 500000, 800000, 'From PKR 500,000/event', 4.3, 368, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 250, 1100, 220, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Eshaal Gold Banquet.', 2);

-- [62] Bahria Auditorium (Karsaz, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Bahria Auditorium', 'venue', 'Karsaz', '100-500', 'Karachi', 'Auditorium and reception space on Karsaz Service Road with climate control and structured seating.', 125000, 260000, 'From PKR 125,000/event', 4.3, 501, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Auditorium / Hall', 100, 500, 90, 'External Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Bahria Auditorium.', 2);

-- [63] Laurel Ballroom (Block A, North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Laurel Ballroom', 'venue', 'Block A, North Nazimabad', '120-600', 'Karachi', 'Modern ballroom for Nikkah, engagement, and Walima gatherings with dedicated service staff.', 280000, 440000, 'From PKR 280,000/event', 4.4, 228, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Ballroom', 120, 600, 100, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Laurel Ballroom.', 2);

-- [64] Sapphire Ballroom (PECHS Block 6, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Sapphire Ballroom', 'venue', 'PECHS Block 6', '100-450', 'Karachi', 'Shahrah-e-Faisal service road ballroom suitable for mid-sized family celebrations.', 200000, 360000, 'From PKR 200,000/event', 3.7, 300, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Ballroom', 100, 450, 70, 'External Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Sapphire Ballroom.', 2);

-- [65] Sarah Palace Banquet (Scheme 33, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Sarah Palace Banquet', 'venue', 'Scheme 33', '200-850', 'Karachi', 'Spacious banquet venue in Scheme 33 offering generous floor plans for large Karachi families.', 320000, 520000, 'From PKR 320,000/event', 4.4, 215, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 200, 850, 160, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Sarah Palace Banquet.', 2);

-- [66] Sham-e-Mehran Banquet (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Sham-e-Mehran Banquet', 'venue', 'Gulshan-e-Iqbal', '150-650', 'Karachi', 'Banquet hall on Abul Hasan Isphahani Road hosting traditional Mehndi, Barat, and Walima events.', 260000, 420000, 'From PKR 260,000/event', 4.3, 190, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 650, 110, 'External Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Sham-e-Mehran Banquet.', 2);

-- [67] Pearl Cruise (Kemari / Port of Karachi, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Pearl Cruise', 'venue', 'Kemari / Port of Karachi', '80-320', 'Karachi', 'Waterfront reception option for intimate luxury gatherings and destination-style celebrations.', 900000, 1600000, 'From PKR 900,000/event', 4.8, 63, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Waterfront / Cruise', 80, 320, 60, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Pearl Cruise.', 2);

-- [68] The Infinity View (Gulistan-e-Johar, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('The Infinity View', 'venue', 'Gulistan-e-Johar', '180-750', 'Karachi', 'Contemporary marquee and banquet space in Gulistan-e-Johar with high ceilings and lighting rigs.', 300000, 650000, 'PKR 300,000 - 650,000', 4.6, 174, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', TRUE, 0),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 1),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Marquee', 180, 750, 150, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at The Infinity View.', 2);

-- [70] Alcazar Resorts (Gadap Town, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Alcazar Resorts', 'venue', 'Gadap Town', '100-500', 'Karachi', 'Farmhouse and resort venue on the outskirts of Karachi suited for daytime Mehndi and outdoor retreats.', 400000, 780000, 'From PKR 400,000/event', 4.5, 132, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 1),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Farmhouse / Resort', 100, 500, 180, 'External Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Alcazar Resorts.', 2);

-- [71] Beach Luxury Hotel (Clifton, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Beach Luxury Hotel', 'venue', 'Clifton', '150-900', 'Karachi', 'Coastal hotel banquet and lawn options for classic Karachi weddings and corporate dinners.', 750000, 1450000, 'From PKR 750,000/event', 4.6, 412, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Hotel Banquet', 150, 900, 220, 'In-house Only');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Beach Luxury Hotel.', 2);

-- [72] Candles Banquet (Gulistan-e-Johar, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Candles Banquet', 'venue', 'Gulistan-e-Johar', '180-800', 'Karachi', 'Well-known Gulistan-e-Johar banquet hall supporting multi-event bookings and buffet setups.', 290000, 510000, 'From PKR 290,000/event', 4.4, 285, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 180, 800, 140, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Candles Banquet.', 2);

-- [73] Chandi Banquet (Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Chandi Banquet', 'venue', 'Nazimabad', '150-600', 'Karachi', 'Classic Nazimabad banquet hall offering reliable lighting, stage space, and family seating.', 210000, 370000, 'From PKR 210,000/event', 4.3, 198, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Banquet Hall', 150, 600, 90, 'External Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Chandi Banquet.', 2);

-- [74] Dewaan Mansion Marquee (DHA Phase 8, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Dewaan Mansion Marquee', 'venue', 'DHA Phase 8', '250-1200', 'Karachi', 'Grand marquee venue in DHA Phase 8 built for high-profile Barat and Walima receptions.', 850000, 1650000, 'From PKR 850,000/event', 4.7, 240, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://www.themansion.pk/assets/img/hero/mansion-marquee-karachi-night-exterior.webp', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', FALSE, 1),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 2),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Marquee', 250, 1200, 250, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Dewaan Mansion Marquee.', 2);

-- [75] Malir Cantt Greens Marquee (Malir Cantt, Karachi)
INSERT INTO vendors (name, category, location, capacity, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES ('Malir Cantt Greens Marquee', 'venue', 'Malir Cantt', '150-750', 'Karachi', 'Cantonment-area marquee with tidy lawns, security access, and ample guest parking.', 380000, 680000, 'From PKR 380,000/event', 4.5, 162, TRUE, TRUE);
SET @venue_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@venue_id, 'https://thecourtmarquee.com/images/hero_1.jpg', TRUE, 0),
(@venue_id, 'https://thecourtmarquee.com/images/about.jpg', FALSE, 1),
(@venue_id, 'https://venuehunt.pk/wp-content/uploads/2025/11/Syed-Marquee-7.jpg', FALSE, 2),
(@venue_id, 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(@venue_id, 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@venue_id, 'Wedding Venue'), (@venue_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@venue_id, 'Full AC'), (@venue_id, 'Valet Parking'), (@venue_id, 'Bridal Room'), (@venue_id, 'Power Backup'), (@venue_id, 'Stage and Lighting');
INSERT INTO venue_details (vendor_id, venue_type, capacity_min, capacity_max, parking_slots, catering_policy) VALUES (@venue_id, 'Marquee / Lawn', 150, 750, 170, 'Both Allowed');
INSERT INTO faqs (vendor_id, question, answer, sort_order) VALUES (@venue_id, 'What is the cancellation policy?', 'Free cancellation up to 60 days before your event date.', 1), (@venue_id, 'Is parking available?', 'Yes, parking is available for guests at Malir Cantt Greens Marquee.', 2);

COMMIT;

SELECT COUNT(*) AS venues FROM vendors WHERE category = 'venue';