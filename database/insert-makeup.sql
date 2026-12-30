USE weddingwala;

-- Run the whole file once. If any line fails, run: ROLLBACK;
START TRANSACTION;

-- [1] Flourish Salon by Aqsa Danish (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2001, 'Flourish Salon by Aqsa Danish', 'makeup', 'Gulshan-e-Iqbal', 'Karachi', 'Salon offering bridal and party makeup, hair styling and skincare.', 25000, 40000, 'PKR 25,000-40,000', 4.5, 1605, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2001, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2001, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2001, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2001, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2001, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2001, 'Bridal Makeup'), (2001, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2001, 'Bridal Makeup'), (2001, 'Party Makeup'), (2001, 'Hair Styling'), (2001, 'Facials');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2001, 'Salon', 6);

-- [2] NABILA Clifton (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2002, 'NABILA Clifton', 'makeup', 'Clifton', 'Karachi', 'Well-known salon with bridal makeup and hair services; its signature bridal package includes a consultation.', 100000, 200000, 'Signature bridal PKR 100,000 + GST', 4.4, 1685, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2002, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2002, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2002, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2002, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2002, 'Bridal Makeup'), (2002, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2002, 'Bridal Makeup'), (2002, 'Hair Styling'), (2002, 'Consultation');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2002, 'Salon', 12);

-- [3] Ivory Salon by Anum Zubair (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2003, 'Ivory Salon by Anum Zubair', 'makeup', 'Gulshan-e-Iqbal', 'Karachi', 'Popular salon for bridal, engagement and Walima makeup with hair styling.', 35000, 70000, 'PKR 35,000-70,000', 4.8, 4998, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2003, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2003, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2003, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2003, 'Bridal Makeup'), (2003, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2003, 'Bridal Makeup'), (2003, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2003, 'Salon', 6);

-- [4] Zehra Abbas Salon (PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2004, 'Zehra Abbas Salon', 'makeup', 'PECHS', 'Karachi', 'Long-running salon offering bridal and party makeup, hair treatments and spa services.', 35000, 70000, 'PKR 35,000-70,000', 4.8, 1131, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2004, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2004, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2004, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2004, 'Bridal Makeup'), (2004, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2004, 'Bridal Makeup'), (2004, 'Hair Styling'), (2004, 'Spa');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2004, 'Salon', 8);

-- [5] Shaista Marghoob Makeup Studio & Salon (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2005, 'Shaista Marghoob Makeup Studio & Salon', 'makeup', 'Clifton', 'Karachi', 'Bridal makeup studio with consultation and optional trial sessions, led by an artist with over 20 years of experience.', 35000, 70000, 'PKR 35,000-70,000', 4.9, 301, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2005, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2005, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2005, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2005, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2005, 'Bridal Makeup'), (2005, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2005, 'Bridal Makeup'), (2005, 'Trial Session'), (2005, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2005, 'Salon', 20);

-- [6] Najia Shakeel Makeup Studio and Salon (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2006, 'Najia Shakeel Makeup Studio and Salon', 'makeup', 'North Nazimabad', 'Karachi', 'Makeup studio in Block H offering bridal, Mayun and party looks.', 25000, 55000, 'PKR 25,000-55,000/event (est.)', 4.9, 596, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2006, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2006, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2006, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2006, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2006, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2006, 'Bridal Makeup'), (2006, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2006, 'Bridal Makeup'), (2006, 'Party Makeup'), (2006, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2006, 'Salon', 10);

-- [7] Ivory Salon by Anum Zubair (Nazimabad Branch) (Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2007, 'Ivory Salon by Anum Zubair (Nazimabad Branch)', 'makeup', 'Nazimabad', 'Karachi', 'Nazimabad No. 4 branch of Ivory Salon for bridal and Walima makeup with hair and dupatta styling.', 30000, 60000, 'PKR 30,000-60,000/event (est.)', 4.9, 3010, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2007, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2007, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2007, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2007, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2007, 'Bridal Makeup'), (2007, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2007, 'Bridal Makeup'), (2007, 'Party Makeup'), (2007, 'Hair Styling'), (2007, 'Dupatta Setting');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2007, 'Salon', 8);

-- [8] Zakia Rukia Salon & Spa (North Branch) (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2008, 'Zakia Rukia Salon & Spa (North Branch)', 'makeup', 'North Nazimabad', 'Karachi', 'Salon and spa in Block F for bridal, Mehndi and party makeup.', 28000, 65000, 'PKR 28,000-65,000/event (est.)', 4.8, 5825, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2008, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2008, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2008, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2008, 'Bridal Makeup'), (2008, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2008, 'Bridal Makeup'), (2008, 'Party Makeup'), (2008, 'Hair Styling'), (2008, 'Spa');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2008, 'Salon', 15);

-- [9] Najla's Beauty Salon & Spa - Nazimabad (Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2009, 'Najla\'s Beauty Salon & Spa - Nazimabad', 'makeup', 'Nazimabad', 'Karachi', 'Salon and spa on Sher Shah Suri Road offering makeup, hair styling and facials.', 20000, 45000, 'PKR 20,000-45,000/event (est.)', 4.7, 236, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2009, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2009, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2009, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2009, 'Bridal Makeup'), (2009, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2009, 'Bridal Makeup'), (2009, 'Party Makeup'), (2009, 'Hair Styling'), (2009, 'Facials');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2009, 'Salon', 12);

-- [10] Rose Beauty Parlour - Nazimabad Branch (Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2010, 'Rose Beauty Parlour - Nazimabad Branch', 'makeup', 'Nazimabad', 'Karachi', 'Block 2 beauty parlour next to Al-Khidmat Hospital with makeup, mehndi and salon services.', 15000, 35000, 'PKR 15,000-35,000/event (est.)', 4.1, 940, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2010, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2010, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2010, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2010, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2010, 'Bridal Makeup'), (2010, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2010, 'Bridal Makeup'), (2010, 'Party Makeup'), (2010, 'Hair Styling'), (2010, 'Mehndi Application');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2010, 'Salon', 20);

-- [11] Lavish Women Salon Korangi No 5 (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2011, 'Lavish Women Salon Korangi No 5', 'makeup', 'Korangi', 'Karachi', 'Women salon on Korangi No. 5 Road for makeup, hair and spa services.', 15000, 35000, 'PKR 15,000-35,000/event (est.)', 4.7, 1851, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2011, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2011, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2011, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2011, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2011, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2011, 'Bridal Makeup'), (2011, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2011, 'Bridal Makeup'), (2011, 'Party Makeup'), (2011, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2011, 'Salon', 10);

-- [12] Helenium Beauty Salon (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2012, 'Helenium Beauty Salon', 'makeup', 'Korangi', 'Karachi', 'Salon in P&T Society, Sector 31-D, offering makeup, mehndi and facials.', 12000, 28000, 'PKR 12,000-28,000/event (est.)', 5, 14, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2012, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2012, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2012, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2012, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2012, 'Bridal Makeup'), (2012, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2012, 'Bridal Makeup'), (2012, 'Party Makeup'), (2012, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2012, 'Salon', 6);

-- [13] SM Beauty SPA (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2013, 'SM Beauty SPA', 'makeup', 'Korangi', 'Karachi', 'Salon and spa in Sector 32-A for event makeup and hair styling.', 12000, 30000, 'PKR 12,000-30,000/event (est.)', 5, 44, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2013, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2013, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2013, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2013, 'Bridal Makeup'), (2013, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2013, 'Bridal Makeup'), (2013, 'Party Makeup'), (2013, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2013, 'Salon', 7);

-- [14] Looks by es (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2014, 'Looks by es', 'makeup', 'Korangi', 'Karachi', 'Salon in Lucknow Society, Sector 31-E, offering bridal services and hair treatments.', 18000, 40000, 'PKR 18,000-40,000/event (est.)', 4.3, 127, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2014, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2014, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2014, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2014, 'Bridal Makeup'), (2014, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2014, 'Bridal Makeup'), (2014, 'Party Makeup'), (2014, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2014, 'Salon', 9);

-- [15] Hello Cutie Salon (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2015, 'Hello Cutie Salon', 'makeup', 'Korangi', 'Karachi', 'Salon on Korangi Crossing Road for makeup, hair and spa services.', 12000, 30000, 'PKR 12,000-30,000/event (est.)', 4.9, 87, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2015, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2015, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2015, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2015, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2015, 'Bridal Makeup'), (2015, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2015, 'Bridal Makeup'), (2015, 'Party Makeup'), (2015, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2015, 'Salon', 5);

-- [16] Angie's Salon and Institute (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2016, 'Angie\'s Salon and Institute', 'makeup', 'DHA Defence', 'Karachi', 'Long-running salon at Khadda Market, DHA Phase 5.', 30000, 65000, 'PKR 30,000-65,000/event (est.)', 4.8, 244, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2016, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2016, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2016, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2016, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2016, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2016, 'Bridal Makeup'), (2016, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2016, 'Bridal Makeup'), (2016, 'Party Makeup'), (2016, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2016, 'Salon', 30);

-- [17] Allenora Annie's Signature Salon (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2017, 'Allenora Annie\'s Signature Salon', 'makeup', 'DHA Defence', 'Karachi', 'Salon and spa in DHA Phase 6.', 25000, 55000, 'PKR 25,000-55,000/event (est.)', 4.4, 201, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2017, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2017, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2017, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2017, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2017, 'Bridal Makeup'), (2017, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2017, 'Bridal Makeup'), (2017, 'Party Makeup'), (2017, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2017, 'Salon', 15);

-- [18] Sana Sarah's Salon & Studio - DHA Branch (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2018, 'Sana Sarah\'s Salon & Studio - DHA Branch', 'makeup', 'DHA Defence', 'Karachi', 'Salon in DHA Phase 6 for bridal and party makeup.', 25000, 60000, 'PKR 25,000-60,000/event (est.)', 4.5, 768, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2018, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2018, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2018, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2018, 'Bridal Makeup'), (2018, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2018, 'Bridal Makeup'), (2018, 'Party Makeup'), (2018, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2018, 'Salon', 12);

-- [19] SARA Salon & Spa (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2019, 'SARA Salon & Spa', 'makeup', 'DHA Defence', 'Karachi', 'Salon and spa in Ittehad Commercial, DHA Phase 6.', 30000, 70000, 'PKR 30,000-70,000/event (est.)', 4.2, 850, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2019, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2019, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2019, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2019, 'Bridal Makeup'), (2019, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2019, 'Bridal Makeup'), (2019, 'Party Makeup'), (2019, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2019, 'Salon', 15);

-- [20] Huda Najmi Studio DHA (DHA Defence, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2020, 'Huda Najmi Studio DHA', 'makeup', 'DHA Defence', 'Karachi', 'Bridal makeup studio in DHA Phase 6.', 35000, 75000, 'PKR 35,000-75,000/event (est.)', 5, 13, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2020, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2020, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2020, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2020, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2020, 'Bridal Makeup'), (2020, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2020, 'Bridal Makeup'), (2020, 'Party Makeup'), (2020, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2020, 'Salon', 7);

-- [21] Imperial Beauty Salon and Spa (Gulshan-e-Iqbal Block 3, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2021, 'Imperial Beauty Salon and Spa', 'makeup', 'Gulshan-e-Iqbal Block 3', 'Karachi', 'Salon and spa for bridal and party makeup.', 20000, 45000, 'PKR 20,000-45,000/event (est.)', 4.5, 678, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2021, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2021, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2021, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2021, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2021, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2021, 'Bridal Makeup'), (2021, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2021, 'Bridal Makeup'), (2021, 'Party Makeup'), (2021, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2021, 'Salon', 12);

-- [22] Hira Farooq Makeup Studio & Salon (Gulshan-e-Iqbal Block 15, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2022, 'Hira Farooq Makeup Studio & Salon', 'makeup', 'Gulshan-e-Iqbal Block 15', 'Karachi', 'Makeup studio and salon offering bridal packages.', 22000, 50000, 'PKR 22,000-50,000/event (est.)', 4.6, 615, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2022, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2022, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2022, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2022, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2022, 'Bridal Makeup'), (2022, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2022, 'Bridal Makeup'), (2022, 'Party Makeup'), (2022, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2022, 'Salon', 10);

-- [23] Huda Najmi Makeup Studio (Gulistan-e-Johar Block 16, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2023, 'Huda Najmi Makeup Studio', 'makeup', 'Gulistan-e-Johar Block 16', 'Karachi', 'Bridal and party makeup studio.', 30000, 65000, 'PKR 30,000-65,000/event (est.)', 4.8, 188, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2023, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2023, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2023, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2023, 'Bridal Makeup'), (2023, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2023, 'Bridal Makeup'), (2023, 'Party Makeup'), (2023, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2023, 'Salon', 7);

-- [24] Atia Farooq Makeup Studio & Spa (Federal B Area (near Gulshan), Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2024, 'Atia Farooq Makeup Studio & Spa', 'makeup', 'Federal B Area (near Gulshan)', 'Karachi', 'Makeup studio and spa.', 18000, 40000, 'PKR 18,000-40,000/event (est.)', 4.8, 126, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2024, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2024, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2024, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2024, 'Bridal Makeup'), (2024, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2024, 'Bridal Makeup'), (2024, 'Party Makeup'), (2024, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2024, 'Salon', 8);

-- [25] Makeup by Urooj Mudassir (Adamjee Nagar Society, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2025, 'Makeup by Urooj Mudassir', 'makeup', 'Adamjee Nagar Society', 'Karachi', 'Bridal and party makeup studio.', 28000, 60000, 'PKR 28,000-60,000/event (est.)', 4.4, 95, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2025, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2025, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2025, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2025, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2025, 'Bridal Makeup'), (2025, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2025, 'Bridal Makeup'), (2025, 'Party Makeup'), (2025, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2025, 'Salon', 12);

-- [26] KH Salon And Spa (Saddar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2026, 'KH Salon And Spa', 'makeup', 'Saddar', 'Karachi', 'Salon in the Saddar area offering bridal and party makeup.', 12000, 30000, 'PKR 12,000-30,000/event (est.)', 5, 52, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2026, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2026, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2026, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2026, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2026, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2026, 'Bridal Makeup'), (2026, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2026, 'Bridal Makeup'), (2026, 'Party Makeup'), (2026, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2026, 'Salon', 5);

-- [27] Shahida's Beauty Salon (Saddar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2027, 'Shahida\'s Beauty Salon', 'makeup', 'Saddar', 'Karachi', 'Salon in the Saddar area offering bridal and party makeup.', 10000, 25000, 'PKR 10,000-25,000/event (est.)', 5, 6, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2027, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2027, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2027, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2027, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2027, 'Bridal Makeup'), (2027, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2027, 'Bridal Makeup'), (2027, 'Party Makeup'), (2027, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2027, 'Salon', 8);

-- [28] Sammy Beauty Parlour & Training Centre (Saddar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2028, 'Sammy Beauty Parlour & Training Centre', 'makeup', 'Saddar', 'Karachi', 'Salon in the Saddar area offering bridal and party makeup.', 10000, 25000, 'PKR 10,000-25,000/event (est.)', 4.5, 20, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2028, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2028, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2028, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2028, 'Bridal Makeup'), (2028, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2028, 'Bridal Makeup'), (2028, 'Party Makeup'), (2028, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2028, 'Salon', 12);

-- [29] Nadra Beauty Parlour (Saddar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2029, 'Nadra Beauty Parlour', 'makeup', 'Saddar', 'Karachi', 'Salon in the Saddar area offering bridal and party makeup.', 8000, 20000, 'PKR 8,000-20,000/event (est.)', 4.5, 13, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2029, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2029, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2029, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2029, 'Bridal Makeup'), (2029, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2029, 'Bridal Makeup'), (2029, 'Party Makeup'), (2029, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2029, 'Salon', 8);

-- [30] Sofia's Beauty Salon (Ramswami (near Saddar), Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2030, 'Sofia\'s Beauty Salon', 'makeup', 'Ramswami (near Saddar)', 'Karachi', 'Salon in the Ramswami (near Saddar) area offering bridal and party makeup.', 12000, 28000, 'PKR 12,000-28,000/event (est.)', 4.9, 32, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2030, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2030, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2030, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2030, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2030, 'Bridal Makeup'), (2030, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2030, 'Bridal Makeup'), (2030, 'Party Makeup'), (2030, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2030, 'Salon', 7);

-- [31] Zakia Rukia Salon (Tariq Road) (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2031, 'Zakia Rukia Salon (Tariq Road)', 'makeup', 'Tariq Road, PECHS', 'Karachi', 'Salon in the Tariq Road, PECHS area offering bridal and party makeup.', 28000, 65000, 'PKR 28,000-65,000/event (est.)', 4.7, 448, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2031, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2031, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2031, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2031, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2031, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2031, 'Bridal Makeup'), (2031, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2031, 'Bridal Makeup'), (2031, 'Party Makeup'), (2031, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2031, 'Salon', 15);

-- [32] Meerab's Bridal Studio (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2032, 'Meerab\'s Bridal Studio', 'makeup', 'Tariq Road, PECHS', 'Karachi', 'Salon in the Tariq Road, PECHS area offering bridal and party makeup.', 18000, 40000, 'PKR 18,000-40,000/event (est.)', 4.6, 65, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2032, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2032, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2032, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2032, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2032, 'Bridal Makeup'), (2032, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2032, 'Bridal Makeup'), (2032, 'Party Makeup'), (2032, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2032, 'Salon', 8);

-- [33] Aaira Khan Salon & Studio (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2033, 'Aaira Khan Salon & Studio', 'makeup', 'Tariq Road, PECHS', 'Karachi', 'Salon in the Tariq Road, PECHS area offering bridal and party makeup.', 20000, 48000, 'PKR 20,000-48,000/event (est.)', 4.7, 1131, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2033, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2033, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2033, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2033, 'Bridal Makeup'), (2033, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2033, 'Bridal Makeup'), (2033, 'Party Makeup'), (2033, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2033, 'Salon', 10);

-- [34] Zoellas Beauty Salon (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2034, 'Zoellas Beauty Salon', 'makeup', 'Tariq Road, PECHS', 'Karachi', 'Salon in the Tariq Road, PECHS area offering bridal and party makeup.', 15000, 35000, 'PKR 15,000-35,000/event (est.)', 4.8, 91, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2034, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2034, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2034, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2034, 'Bridal Makeup'), (2034, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2034, 'Bridal Makeup'), (2034, 'Party Makeup'), (2034, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2034, 'Salon', 7);

-- [35] Najla's Beauty Parlour (Tariq Road) (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2035, 'Najla\'s Beauty Parlour (Tariq Road)', 'makeup', 'Tariq Road, PECHS', 'Karachi', 'Salon in the Tariq Road, PECHS area offering bridal and party makeup.', 18000, 42000, 'PKR 18,000-42,000/event (est.)', 4.5, 707, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2035, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2035, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2035, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2035, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2035, 'Bridal Makeup'), (2035, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2035, 'Bridal Makeup'), (2035, 'Party Makeup'), (2035, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2035, 'Salon', 15);

-- [36] Hamida's Salon & Studio (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2036, 'Hamida\'s Salon & Studio', 'makeup', 'Clifton', 'Karachi', 'Salon in the Clifton area offering bridal and party makeup.', 25000, 55000, 'PKR 25,000-55,000/event (est.)', 4.5, 152, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2036, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2036, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2036, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2036, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2036, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2036, 'Bridal Makeup'), (2036, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2036, 'Bridal Makeup'), (2036, 'Party Makeup'), (2036, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2036, 'Salon', 15);

-- [37] Mona J Salon Clifton (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2037, 'Mona J Salon Clifton', 'makeup', 'Clifton', 'Karachi', 'Salon in the Clifton area offering bridal and party makeup.', 28000, 65000, 'PKR 28,000-65,000/event (est.)', 4.8, 282, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2037, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2037, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2037, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2037, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2037, 'Bridal Makeup'), (2037, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2037, 'Bridal Makeup'), (2037, 'Party Makeup'), (2037, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2037, 'Salon', 20);

-- [38] Beauty With Grace Salon (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2038, 'Beauty With Grace Salon', 'makeup', 'Clifton', 'Karachi', 'Salon in the Clifton area offering bridal and party makeup.', 18000, 40000, 'PKR 18,000-40,000/event (est.)', 4.8, 36, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2038, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2038, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2038, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2038, 'Bridal Makeup'), (2038, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2038, 'Bridal Makeup'), (2038, 'Party Makeup'), (2038, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2038, 'Salon', 7);

-- [39] Nadoz Beauty Salon (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2039, 'Nadoz Beauty Salon', 'makeup', 'Clifton', 'Karachi', 'Salon in the Clifton area offering bridal and party makeup.', 25000, 55000, 'PKR 25,000-55,000/event (est.)', 4.6, 40, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2039, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2039, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2039, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2039, 'Bridal Makeup'), (2039, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2039, 'Bridal Makeup'), (2039, 'Party Makeup'), (2039, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2039, 'Salon', 15);

-- [40] Murk Naz Makeup Studio & Academy (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2040, 'Murk Naz Makeup Studio & Academy', 'makeup', 'Clifton', 'Karachi', 'Salon in the Clifton area offering bridal and party makeup.', 22000, 50000, 'PKR 22,000-50,000/event (est.)', 4.1, 9, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2040, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2040, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2040, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2040, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2040, 'Bridal Makeup'), (2040, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2040, 'Bridal Makeup'), (2040, 'Party Makeup'), (2040, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2040, 'Salon', 8);

-- [41] Kashee's Beauty Parlour Gulshan (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2041, 'Kashee\'s Beauty Parlour Gulshan', 'makeup', 'Gulshan-e-Iqbal', 'Karachi', 'Salon in the Gulshan-e-Iqbal area offering bridal and party makeup.', 25000, 60000, 'PKR 25,000-60,000/event (est.)', 4.4, 2256, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2041, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2041, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2041, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2041, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2041, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2041, 'Bridal Makeup'), (2041, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2041, 'Bridal Makeup'), (2041, 'Party Makeup'), (2041, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2041, 'Salon', 10);

-- [42] Zahras Salon and Studio (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2042, 'Zahras Salon and Studio', 'makeup', 'Gulshan-e-Iqbal', 'Karachi', 'Salon in the Gulshan-e-Iqbal area offering bridal and party makeup.', 15000, 35000, 'PKR 15,000-35,000/event (est.)', 4.7, 106, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2042, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2042, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2042, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2042, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2042, 'Bridal Makeup'), (2042, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2042, 'Bridal Makeup'), (2042, 'Party Makeup'), (2042, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2042, 'Salon', 8);

-- [43] Komal Kashif Salon and Studio (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2043, 'Komal Kashif Salon and Studio', 'makeup', 'Gulshan-e-Iqbal', 'Karachi', 'Salon in the Gulshan-e-Iqbal area offering bridal and party makeup.', 20000, 45000, 'PKR 20,000-45,000/event (est.)', 4.9, 96, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2043, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2043, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2043, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2043, 'Bridal Makeup'), (2043, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2043, 'Bridal Makeup'), (2043, 'Party Makeup'), (2043, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2043, 'Salon', 7);

-- [44] Ayesha Aman Premium Women Salon & Spa (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2044, 'Ayesha Aman Premium Women Salon & Spa', 'makeup', 'Gulshan-e-Iqbal', 'Karachi', 'Salon in the Gulshan-e-Iqbal area offering bridal and party makeup.', 18000, 40000, 'PKR 18,000-40,000/event (est.)', 4.5, 27, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2044, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2044, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2044, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2044, 'Bridal Makeup'), (2044, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2044, 'Bridal Makeup'), (2044, 'Party Makeup'), (2044, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2044, 'Salon', 9);

-- [45] Glam & Glow Beauty Salon (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2045, 'Glam & Glow Beauty Salon', 'makeup', 'Gulshan-e-Iqbal', 'Karachi', 'Salon in the Gulshan-e-Iqbal area offering bridal and party makeup.', 15000, 35000, 'PKR 15,000-35,000/event (est.)', 4.4, 19, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2045, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2045, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2045, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2045, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2045, 'Bridal Makeup'), (2045, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2045, 'Bridal Makeup'), (2045, 'Party Makeup'), (2045, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2045, 'Salon', 6);

-- [46] Basma Umair Hair & Makeup Studio (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2046, 'Basma Umair Hair & Makeup Studio', 'makeup', 'Federal B Area', 'Karachi', 'Salon in the Federal B Area area offering bridal and party makeup.', 18000, 40000, 'PKR 18,000-40,000/event (est.)', 4.8, 11, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2046, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2046, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2046, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2046, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2046, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2046, 'Bridal Makeup'), (2046, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2046, 'Bridal Makeup'), (2046, 'Party Makeup'), (2046, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2046, 'Salon', 8);

-- [47] Miracle Saloon by Umber Shahzad (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2047, 'Miracle Saloon by Umber Shahzad', 'makeup', 'Federal B Area', 'Karachi', 'Salon in the Federal B Area area offering bridal and party makeup.', 12000, 30000, 'PKR 12,000-30,000/event (est.)', 3.9, 69, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2047, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2047, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2047, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2047, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2047, 'Bridal Makeup'), (2047, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2047, 'Bridal Makeup'), (2047, 'Party Makeup'), (2047, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2047, 'Salon', 7);

-- [48] Tarfeeha Beauty Saloon (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2048, 'Tarfeeha Beauty Saloon', 'makeup', 'Federal B Area', 'Karachi', 'Salon in the Federal B Area area offering bridal and party makeup.', 10000, 25000, 'PKR 10,000-25,000/event (est.)', 5, 14, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2048, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2048, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2048, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2048, 'Bridal Makeup'), (2048, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2048, 'Bridal Makeup'), (2048, 'Party Makeup'), (2048, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2048, 'Salon', 5);

-- [49] Shah Jahan Salon by Farida Khan (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2049, 'Shah Jahan Salon by Farida Khan', 'makeup', 'Federal B Area', 'Karachi', 'Salon in the Federal B Area area offering bridal and party makeup.', 15000, 35000, 'PKR 15,000-35,000/event (est.)', 4.9, 17, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2049, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2049, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2049, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2049, 'Bridal Makeup'), (2049, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2049, 'Bridal Makeup'), (2049, 'Party Makeup'), (2049, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2049, 'Salon', 10);

-- [50] Face & Hair Beauty Salon (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2050, 'Face & Hair Beauty Salon', 'makeup', 'Federal B Area', 'Karachi', 'Salon in the Federal B Area area offering bridal and party makeup.', 10000, 25000, 'PKR 10,000-25,000/event (est.)', 4.9, 16, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2050, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2050, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2050, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2050, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2050, 'Bridal Makeup'), (2050, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2050, 'Bridal Makeup'), (2050, 'Party Makeup'), (2050, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2050, 'Salon', 6);

-- [51] Saima B Bridal Makeup (Rukhsaar Beauty Parlour) (Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2051, 'Saima B Bridal Makeup (Rukhsaar Beauty Parlour)', 'makeup', 'Malir', 'Karachi', 'Salon in the Malir area offering bridal and party makeup.', 10000, 25000, 'PKR 10,000-25,000/event (est.)', 5, 2, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2051, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2051, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2051, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2051, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2051, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2051, 'Bridal Makeup'), (2051, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2051, 'Bridal Makeup'), (2051, 'Party Makeup'), (2051, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2051, 'Salon', 8);

-- [52] Waqar's Salon (Model Colony, Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2052, 'Waqar\'s Salon', 'makeup', 'Model Colony, Malir', 'Karachi', 'Salon in the Model Colony, Malir area offering bridal and party makeup.', 18000, 40000, 'PKR 18,000-40,000/event (est.)', 4.4, 423, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2052, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2052, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2052, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2052, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2052, 'Bridal Makeup'), (2052, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2052, 'Bridal Makeup'), (2052, 'Party Makeup'), (2052, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2052, 'Salon', 12);

-- [53] Fresh Rose Beauty Salon (Malir, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2053, 'Fresh Rose Beauty Salon', 'makeup', 'Malir', 'Karachi', 'Salon in the Malir area offering bridal and party makeup.', 10000, 25000, 'PKR 10,000-25,000/event (est.)', 4.6, 14, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2053, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2053, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2053, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2053, 'Bridal Makeup'), (2053, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2053, 'Bridal Makeup'), (2053, 'Party Makeup'), (2053, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2053, 'Salon', 6);

-- [54] Callidora Beauty Clinic & Institute (Malir Cantonment, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2054, 'Callidora Beauty Clinic & Institute', 'makeup', 'Malir Cantonment', 'Karachi', 'Salon in the Malir Cantonment area offering bridal and party makeup.', 18000, 40000, 'PKR 18,000-40,000/event (est.)', 4.6, 36, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2054, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2054, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2054, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2054, 'Bridal Makeup'), (2054, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2054, 'Bridal Makeup'), (2054, 'Party Makeup'), (2054, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2054, 'Salon', 8);

-- [55] The Glam Loft Salon & Spa (Malir Cantonment, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2055, 'The Glam Loft Salon & Spa', 'makeup', 'Malir Cantonment', 'Karachi', 'Salon in the Malir Cantonment area offering bridal and party makeup.', 22000, 48000, 'PKR 22,000-48,000/event (est.)', 4.8, 216, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2055, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2055, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2055, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2055, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2055, 'Bridal Makeup'), (2055, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2055, 'Bridal Makeup'), (2055, 'Party Makeup'), (2055, 'Hair Styling');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2055, 'Salon', 7);

-- [56] Sana Sara's Salon (Clifton, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2056, 'Sana Sara\'s Salon', 'makeup', 'Clifton', 'Karachi', 'Established Karachi bridal salon offering HD/airbrush bridal makeup, hair styling, and trials.', 65000, 180000, 'From PKR 65,000', 4.8, 420, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2056, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2056, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2056, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2056, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2056, 'Bridal Makeup'), (2056, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2056, 'Bridal Makeup'), (2056, 'Hair Styling'), (2056, 'Trial Session'), (2056, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2056, 'Salon', 18);

-- [57] Depilex Bridal Studio (DHA Phase 6, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2057, 'Depilex Bridal Studio', 'makeup', 'DHA Phase 6', 'Karachi', 'Full-service salon for bridal, Nikkah, party makeup, and pre-wedding grooming.', 55000, 150000, 'From PKR 55,000', 4.7, 360, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2057, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2057, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2057, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2057, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2057, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2057, 'Bridal Makeup'), (2057, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2057, 'Bridal Makeup'), (2057, 'Hair Styling'), (2057, 'Trial Session'), (2057, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2057, 'Salon', 20);

-- [58] Kashees Bridal Lounge (Tariq Road, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2058, 'Kashees Bridal Lounge', 'makeup', 'Tariq Road', 'Karachi', 'Iconic bridal makeup and styling studio known for traditional Barat and Walima looks.', 75000, 220000, 'From PKR 75,000', 4.7, 510, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2058, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2058, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2058, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 2),
(2058, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2058, 'Bridal Makeup'), (2058, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2058, 'Bridal Makeup'), (2058, 'Hair Styling'), (2058, 'Trial Session'), (2058, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2058, 'Salon', 22);

-- [59] Anum Waseem Makeup (PECHS, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2059, 'Anum Waseem Makeup', 'makeup', 'PECHS', 'Karachi', 'Bridal and party artist focusing on soft-glam complexion work and custom lash styling.', 38000, 95000, 'PKR 38,000 - 95,000', 4.9, 148, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2059, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2059, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 1),
(2059, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 2),
(2059, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2059, 'Bridal Makeup'), (2059, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2059, 'Bridal Makeup'), (2059, 'Hair Styling'), (2059, 'Trial Session'), (2059, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2059, 'Freelance', 9);

-- [60] Hina's Beauty Parlor (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2060, 'Hina\'s Beauty Parlor', 'makeup', 'Gulshan-e-Iqbal', 'Karachi', 'Neighborhood salon offering Mehndi, Barat, and Walima makeup plus mehndi application.', 22000, 58000, 'PKR 22,000 - 58,000', 4.6, 215, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2060, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(2060, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 1),
(2060, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2060, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2060, 'Bridal Makeup'), (2060, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2060, 'Bridal Makeup'), (2060, 'Hair Styling'), (2060, 'Trial Session'), (2060, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2060, 'Salon', 12);

-- [61] Maha's Glam Studio (North Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2061, 'Maha\'s Glam Studio', 'makeup', 'North Nazimabad', 'Karachi', 'North Nazimabad makeup studio for brides, bridesmaids, and family event styling.', 25000, 65000, 'PKR 25,000 - 65,000', 4.7, 132, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2061, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(2061, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2061, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2061, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2061, 'Bridal Makeup'), (2061, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2061, 'Bridal Makeup'), (2061, 'Hair Styling'), (2061, 'Trial Session'), (2061, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2061, 'Salon', 8);

-- [62] Zara Khan Bridal Art (DHA Phase 5, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2062, 'Zara Khan Bridal Art', 'makeup', 'DHA Phase 5', 'Karachi', 'Editorial bridal makeup artist offering on-location venue touch-ups and hair extensions.', 48000, 125000, 'PKR 48,000 - 125,000', 4.9, 119, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2062, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2062, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2062, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2062, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2062, 'Bridal Makeup'), (2062, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2062, 'Bridal Makeup'), (2062, 'Hair Styling'), (2062, 'Trial Session'), (2062, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2062, 'Freelance', 10);

-- [63] Samina's Makeover (Gulistan-e-Johar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2063, 'Samina\'s Makeover', 'makeup', 'Gulistan-e-Johar', 'Karachi', 'Gulistan-e-Johar beauty lounge for Nikkah, Barat, and Walima packages.', 24000, 62000, 'PKR 24,000 - 62,000', 4.6, 174, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2063, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2063, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2063, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2063, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2063, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2063, 'Bridal Makeup'), (2063, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2063, 'Bridal Makeup'), (2063, 'Hair Styling'), (2063, 'Trial Session'), (2063, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2063, 'Salon', 11);

-- [64] Mehreen Beauty Bar (Bahadurabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2064, 'Mehreen Beauty Bar', 'makeup', 'Bahadurabad', 'Karachi', 'Modern studio specializing in luminous Walima looks, skincare prep, and dupatta setting.', 35000, 88000, 'PKR 35,000 - 88,000', 4.8, 96, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2064, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2064, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2064, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 2),
(2064, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2064, 'Bridal Makeup'), (2064, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2064, 'Bridal Makeup'), (2064, 'Hair Styling'), (2064, 'Trial Session'), (2064, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2064, 'Salon', 7);

-- [65] Alina Rizvi Makeup (Clifton Block 2, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2065, 'Alina Rizvi Makeup', 'makeup', 'Clifton Block 2', 'Karachi', 'Bridal artist known for natural, camera-ready finishes and multi-day wedding bookings.', 52000, 135000, 'PKR 52,000 - 135,000', 4.9, 88, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2065, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2065, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 1),
(2065, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 2),
(2065, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2065, 'Bridal Makeup'), (2065, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2065, 'Bridal Makeup'), (2065, 'Hair Styling'), (2065, 'Trial Session'), (2065, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2065, 'Freelance', 9);

-- [66] Rida's Salon & Spa (Nazimabad, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2066, 'Rida\'s Salon & Spa', 'makeup', 'Nazimabad', 'Karachi', 'Family salon providing bridal makeup, facials, manicure/pedicure, and hair styling.', 20000, 52000, 'PKR 20,000 - 52,000', 4.5, 190, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2066, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(2066, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 1),
(2066, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2066, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2066, 'Bridal Makeup'), (2066, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2066, 'Bridal Makeup'), (2066, 'Hair Styling'), (2066, 'Trial Session'), (2066, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2066, 'Salon', 14);

-- [67] Faryal Studio (Shahrah-e-Faisal, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2067, 'Faryal Studio', 'makeup', 'Shahrah-e-Faisal', 'Karachi', 'Conveniently located makeup studio for brides traveling from Cantt, PECHS, and Gulshan.', 40000, 105000, 'PKR 40,000 - 105,000', 4.8, 112, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2067, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(2067, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2067, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2067, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2067, 'Bridal Makeup'), (2067, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2067, 'Bridal Makeup'), (2067, 'Hair Styling'), (2067, 'Trial Session'), (2067, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2067, 'Salon', 10);

-- [68] Ayesha Tariq Glam (DHA Phase 8, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2068, 'Ayesha Tariq Glam', 'makeup', 'DHA Phase 8', 'Karachi', 'Luxury bridal and party makeup artist offering trial sessions and venue-side assistance.', 60000, 160000, 'PKR 60,000 - 160,000', 4.9, 74, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2068, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2068, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2068, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2068, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2068, 'Bridal Makeup'), (2068, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2068, 'Bridal Makeup'), (2068, 'Hair Styling'), (2068, 'Trial Session'), (2068, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2068, 'Freelance', 11);

-- [69] Kiran's Beauty Hub (Malir Cantt, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2069, 'Kiran\'s Beauty Hub', 'makeup', 'Malir Cantt', 'Karachi', 'Cantonment salon offering bridal packages, party hair/makeup, and mehndi services.', 23000, 60000, 'PKR 23,000 - 60,000', 4.7, 103, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2069, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2069, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2069, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2069, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2069, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2069, 'Bridal Makeup'), (2069, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2069, 'Bridal Makeup'), (2069, 'Hair Styling'), (2069, 'Trial Session'), (2069, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2069, 'Salon', 9);

-- [70] Sadia Hashmi Makeup (Karsaz, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2070, 'Sadia Hashmi Makeup', 'makeup', 'Karsaz', 'Karachi', 'Bridal makeup artist catering to Nikkah, Mehndi, and reception events across Karachi.', 32000, 82000, 'PKR 32,000 - 82,000', 4.8, 67, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2070, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', TRUE, 0),
(2070, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 1),
(2070, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 2),
(2070, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2070, 'Bridal Makeup'), (2070, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2070, 'Bridal Makeup'), (2070, 'Hair Styling'), (2070, 'Trial Session'), (2070, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2070, 'Freelance', 7);

-- [71] Nadia's Bridal Lounge (Federal B Area, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2071, 'Nadia\'s Bridal Lounge', 'makeup', 'Federal B Area', 'Karachi', 'Long-running FB Area salon known for classic bridal hairdos and affordable party packages.', 21000, 55000, 'PKR 21,000 - 55,000', 4.6, 228, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2071, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', TRUE, 0),
(2071, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 1),
(2071, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 2),
(2071, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2071, 'Bridal Makeup'), (2071, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2071, 'Bridal Makeup'), (2071, 'Hair Styling'), (2071, 'Trial Session'), (2071, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2071, 'Salon', 15);

-- [72] Hooria Artistry (Boat Basin, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2072, 'Hooria Artistry', 'makeup', 'Boat Basin', 'Karachi', 'Boutique makeup studio offering soft-sculpted bridal looks and group party bookings.', 44000, 115000, 'PKR 44,000 - 115,000', 4.8, 81, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2072, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(2072, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 1),
(2072, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 2),
(2072, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2072, 'Bridal Makeup'), (2072, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2072, 'Bridal Makeup'), (2072, 'Hair Styling'), (2072, 'Trial Session'), (2072, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2072, 'Salon', 8);

-- [73] Rimsha Beauty Studio (Korangi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2073, 'Rimsha Beauty Studio', 'makeup', 'Korangi', 'Karachi', 'Accessible Korangi studio offering bridal makeup, mehndi, and engagement styling.', 18000, 48000, 'PKR 18,000 - 48,000', 4.5, 94, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2073, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', TRUE, 0),
(2073, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', FALSE, 1),
(2073, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 2),
(2073, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2073, 'Bridal Makeup'), (2073, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2073, 'Bridal Makeup'), (2073, 'Hair Styling'), (2073, 'Trial Session'), (2073, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2073, 'Salon', 7);

-- [74] Eman Siddiqui Glam (Bahria Town Karachi, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2074, 'Eman Siddiqui Glam', 'makeup', 'Bahria Town Karachi', 'Karachi', 'Bridal artist serving Bahria Town and M9 corridor families with on-site packages.', 36000, 92000, 'PKR 36,000 - 92,000', 4.8, 59, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2074, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2074, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2074, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2074, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2074, 'Bridal Makeup'), (2074, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2074, 'Bridal Makeup'), (2074, 'Hair Styling'), (2074, 'Trial Session'), (2074, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2074, 'Freelance', 6);

-- [75] Zoya's Salon & Studio (Saddar, Karachi)
INSERT INTO vendors (id, name, category, location, city, about, price_min, price_max, price_label, rating, review_count, is_verified, is_recommended) VALUES (2075, 'Zoya\'s Salon & Studio', 'makeup', 'Saddar', 'Karachi', 'Central Karachi salon offering bridal makeup, dressing, and party hair styling.', 26000, 68000, 'PKR 26,000 - 68,000', 4.6, 152, TRUE, TRUE);
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(2075, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/9e921708-a458-4b80-8daf-4abd4c6fd1cd-how-to-book-a-bridal-makeup-artist-trials-and-deposits-ai-5b2b92ec5a18ac82.webp', TRUE, 0),
(2075, 'https://moshazbeautysalon.com/wp-content/uploads/2026/06/nshoot1.jpeg', FALSE, 1),
(2075, 'https://pub-1591da886b774b999572a827d4a60dd1.r2.dev/blog/gallery/1/1fe35d1d-1fed-4187-ace2-65dd3acf16d4-bridal-makeup-prices-in-pakistan-salon-vs-freelance-ai-5705b80370e891e1.webp', FALSE, 2),
(2075, 'https://images.unsplash.com/photo-1487412947147-5cebf100ffc2?auto=format&fit=crop&w=1200&q=80', FALSE, 3),
(2075, 'https://images.unsplash.com/photo-1522337360788-8b13dee7a37e?auto=format&fit=crop&w=1200&q=80', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (2075, 'Bridal Makeup'), (2075, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (2075, 'Bridal Makeup'), (2075, 'Hair Styling'), (2075, 'Trial Session'), (2075, 'Venue Touch-ups');
INSERT INTO makeup_details (vendor_id, artist_type, experience_years) VALUES (2075, 'Salon', 13);

COMMIT;

SELECT COUNT(*) AS makeup FROM vendors WHERE category = 'makeup';