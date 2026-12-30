USE weddingwala;

-- Run the whole file once (lightning icon). If any line fails, run: ROLLBACK;
START TRANSACTION;

-- [1] Elite Wedding Cars (EXAMPLE) (DHA Phase 2, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Elite Wedding Cars (EXAMPLE)', 'car-rental', 'DHA Phase 2', 'Karachi', 'Luxury and vintage wedding cars with professional chauffeurs.', 15000, 50000, 'PKR 15,000/day', 'per_day', 4.7, 65, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://example.com/car-main.jpg', TRUE, 0);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup'), (@vendor_id, 'Vintage Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Rolls Royce Ghost', 'Luxury', 'Petrol', TRUE);

-- [2] ZJ Rent A Car (Gulberg, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('ZJ Rent A Car', 'car-rental', 'Gulberg', 'Karachi', 'Rent-a-car service with self-drive and chauffeur options, including sedans and SUVs.', 5500, 50000, 'From PKR 5,500/day', 'per_day', 4.7, 178, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Chauffeur'), (@vendor_id, 'Self-drive'), (@vendor_id, 'Doorstep Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Prado TX', 'SUV', 'Petrol', TRUE);

-- [3] Pak Dream Rent A Car (Gulistan-e-Johar, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Pak Dream Rent A Car', 'car-rental', 'Gulistan-e-Johar', 'Karachi', 'Chauffeur-driven rental with sedans, SUVs, vans and luxury cars.', 5500, 100000, 'From PKR 5,500/day', 'per_day', 4.9, 243, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars'), (@vendor_id, 'Luxury Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Audi A4', 'Luxury', 'Petrol', TRUE);

-- [4] Karachi Rental Car Service (Defence, Korangi Road, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Karachi Rental Car Service', 'car-rental', 'Defence, Korangi Road', 'Karachi', 'Car hire with drivers, used by families for weddings and city travel.', 4000, 30000, 'From PKR 4,000/day', 'per_day', 5, 110, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Multiple Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Fortuner', 'Luxury / SUV', 'Petrol', TRUE);

-- [5] City Car Rentals Karachi (DHA Phase 2, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('City Car Rentals Karachi', 'car-rental', 'DHA Phase 2', 'Karachi', 'Rent-a-car with drivers for daily and weekly bookings in Karachi.', 15000, 37500, 'From PKR 15,000/day', 'per_day', 4.9, 308, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Weekly Packages');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Honda Civic', 'Luxury / SUV', 'Petrol', TRUE);

-- [6] Karachi City Rent A Car Service (Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Karachi City Rent A Car Service', 'car-rental', 'Nazimabad', 'Karachi', 'Car rental with drivers, reviewed for clean vehicles and punctual service.', 15000, 37500, 'From PKR 15,000/day', 'per_day', 4.9, 369, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Audi A6', 'Luxury / SUV', 'Petrol', TRUE);

-- [7] Car Plus Rent A Car - North Nazimabad (North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Car Plus Rent A Car - North Nazimabad', 'car-rental', 'North Nazimabad', 'Karachi', 'Rent-a-car in Block N near Peoples Chowrangi offering cars with drivers.', 6000, 35000, 'PKR 6,000-35,000/day (est.)', 'per_day', 4.6, 43, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [8] Sameer Rent A Car Karachi (Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Sameer Rent A Car Karachi', 'car-rental', 'Nazimabad', 'Karachi', 'Block 2 rent-a-car offering clean cars with drivers.', 5000, 25000, 'PKR 5,000-25,000/day (est.)', 'per_day', 4.9, 27, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Honda Civic', 'Sedan', 'Petrol', TRUE);

-- [9] U A RENT A CAR (Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('U A RENT A CAR', 'car-rental', 'Nazimabad', 'Karachi', 'Paposh Nagar, Block 5 rent-a-car with chauffeur-driven vehicles.', 6000, 40000, 'PKR 6,000-40,000/day (est.)', 'per_day', 4.8, 58, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [10] Shifa Zaman Rant A Car Karachi (North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Shifa Zaman Rant A Car Karachi', 'car-rental', 'North Nazimabad', 'Karachi', 'Car rental at Aero Regent Plaza, Block F.', 5000, 22000, 'PKR 5,000-22,000/day (est.)', 'per_day', 4.8, 25, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Suzuki Cultus', 'Hatchback', 'Petrol', TRUE);

-- [11] Zia Rent a Car Services (North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Zia Rent a Car Services', 'car-rental', 'North Nazimabad', 'Karachi', 'Block K rent-a-car offering packages with drivers.', 5500, 30000, 'PKR 5,500-30,000/day (est.)', 'per_day', 4.8, 32, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Honda City', 'Sedan', 'Petrol', TRUE);

-- [12] Korangi Rent a car (Korangi, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Korangi Rent a car', 'car-rental', 'Korangi', 'Karachi', 'Rent-a-car in Korangi No. 5, Sector 35-F.', 5000, 20000, 'PKR 5,000-20,000/day (est.)', 'per_day', 5, 11, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [13] Labbaik Motors & Rent A Car (Korangi, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Labbaik Motors & Rent A Car', 'car-rental', 'Korangi', 'Karachi', 'Rent-a-car in Sector 35-F.', 5000, 25000, 'PKR 5,000-25,000/day (est.)', 'per_day', 5, 4, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Honda Civic', 'Sedan', 'Petrol', TRUE);

-- [14] M.waseem rent a Car (Korangi, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('M.waseem rent a Car', 'car-rental', 'Korangi', 'Karachi', 'Rent-a-car office in Sector 32-A.', 4500, 18000, 'PKR 4,500-18,000/day (est.)', 'per_day', 5, 2, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Suzuki Cultus', 'Hatchback', 'Petrol', TRUE);

-- [15] RTS Travel Agency Rent A Car (Korangi, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('RTS Travel Agency Rent A Car', 'car-rental', 'Korangi', 'Karachi', 'Travel agency in Sector 33-E offering cars with drivers.', 5500, 25000, 'PKR 5,500-25,000/day (est.)', 'per_day', 5, 2, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Yaris', 'Sedan', 'Petrol', TRUE);

-- [16] Memon tours Rent a car (Korangi, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Memon tours Rent a car', 'car-rental', 'Korangi', 'Karachi', 'Tours and rent-a-car service in Korangi No. 4.', 5000, 22000, 'PKR 5,000-22,000/day (est.)', 'per_day', 5, 1, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Honda City', 'Sedan', 'Petrol', TRUE);

-- [17] Car4Rent Self Drive DHA Branch (DHA Defence, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Car4Rent Self Drive DHA Branch', 'car-rental', 'DHA Defence', 'Karachi', 'Self-drive car rental in DHA Phase 6.', 7000, 35000, 'PKR 7,000-35,000/day (est.)', 'per_day', 4.9, 26, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Self Drive');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', FALSE);

-- [18] Ts Car Rentals (DHA Defence, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Ts Car Rentals', 'car-rental', 'DHA Defence', 'Karachi', 'Car rental in DHA Phase 2 Extension.', 8000, 45000, 'PKR 8,000-45,000/day (est.)', 'per_day', 5, 25, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [19] Quick Rent a Car DHA Branch (DHA Defence, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Quick Rent a Car DHA Branch', 'car-rental', 'DHA Defence', 'Karachi', 'Car rental in DHA Phase 2.', 7000, 40000, 'PKR 7,000-40,000/day (est.)', 'per_day', 5, 4, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [20] A.A Rent A Car DHA (DHA Defence, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('A.A Rent A Car DHA', 'car-rental', 'DHA Defence', 'Karachi', 'Car rental in Jami Commercial, DHA Phase 7.', 6000, 30000, 'PKR 6,000-30,000/day (est.)', 'per_day', 5, 1, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [21] Aziz Rent a Car DHA (DHA Defence, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Aziz Rent a Car DHA', 'car-rental', 'DHA Defence', 'Karachi', 'Car rental in Shahbaz Commercial, DHA Phase 6.', 6000, 30000, 'PKR 6,000-30,000/day (est.)', 'per_day', 5, 1, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [22] Car4Rent University Road (University Road, Gulistan-e-Johar, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Car4Rent University Road', 'car-rental', 'University Road, Gulistan-e-Johar', 'Karachi', 'Self-drive car rental opposite Shaikh Zaid Islamic Centre.', 6000, 30000, 'PKR 6,000-30,000/day (est.)', 'per_day', 4.8, 317, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Self Drive');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', FALSE);

-- [23] Burhan Rent A Car (University Road, Gulzar-e-Hijri, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Burhan Rent A Car', 'car-rental', 'University Road, Gulzar-e-Hijri', 'Karachi', 'Car rental with drivers on Main University Road.', 5500, 30000, 'PKR 5,500-30,000/day (est.)', 'per_day', 4.6, 326, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [24] CarOnRent Self Drive (University Road, Gulistan-e-Johar, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('CarOnRent Self Drive', 'car-rental', 'University Road, Gulistan-e-Johar', 'Karachi', 'Self-drive car rental on Main University Road.', 5000, 25000, 'PKR 5,000-25,000/day (est.)', 'per_day', 5, 87, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Self Drive');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', FALSE);

-- [25] Rent A Car Wala (University Road, Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Rent A Car Wala', 'car-rental', 'University Road, Gulshan-e-Iqbal', 'Karachi', 'Car rental near Expo Centre, including wedding cars.', 6000, 35000, 'PKR 6,000-35,000/day (est.)', 'per_day', 5, 29, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [26] Harmain Rent A Car (University Road, Gulistan-e-Johar, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Harmain Rent A Car', 'car-rental', 'University Road, Gulistan-e-Johar', 'Karachi', 'Car rental on Main University Road.', 5500, 32000, 'PKR 5,500-32,000/day (est.)', 'per_day', 4.7, 26, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [27] Standard Rent a Car (Saddar, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Standard Rent a Car', 'car-rental', 'Saddar', 'Karachi', 'Car rental in the Saddar area.', 5500, 28000, 'PKR 5,500-28,000/day (est.)', 'per_day', 0, 0, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [28] Karachi Rent A Car (Civil Lines (near Saddar), Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Karachi Rent A Car', 'car-rental', 'Civil Lines (near Saddar)', 'Karachi', 'Car rental in the Civil Lines (near Saddar) area.', 6000, 40000, 'PKR 6,000-40,000/day (est.)', 'per_day', 4.8, 23, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [29] Fast Rent A Car (Saddar, Mission Road, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Fast Rent A Car', 'car-rental', 'Saddar, Mission Road', 'Karachi', 'Car rental in the Saddar, Mission Road area.', 5000, 25000, 'PKR 5,000-25,000/day (est.)', 'per_day', 5, 13, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [30] Avri Rent A Car Karachi (Fatima Jinnah Road, Cantt, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Avri Rent A Car Karachi', 'car-rental', 'Fatima Jinnah Road, Cantt', 'Karachi', 'Car rental in the Fatima Jinnah Road, Cantt area.', 7000, 45000, 'PKR 7,000-45,000/day (est.)', 'per_day', 4.9, 43, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [31] Al Wadood Transportation and Rent a Car (Saddar, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Al Wadood Transportation and Rent a Car', 'car-rental', 'Saddar', 'Karachi', 'Car rental in the Saddar area.', 5000, 25000, 'PKR 5,000-25,000/day (est.)', 'per_day', 5, 2, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [32] Rent a Car Tariq Road (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Rent a Car Tariq Road', 'car-rental', 'Tariq Road, PECHS', 'Karachi', 'Car rental in the Tariq Road, PECHS area.', 5000, 28000, 'PKR 5,000-28,000/day (est.)', 'per_day', 5, 21, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [33] Car Rental Service Karachi (Khalid Bin Waleed Road, PECHS, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Car Rental Service Karachi', 'car-rental', 'Khalid Bin Waleed Road, PECHS', 'Karachi', 'Car rental in the Khalid Bin Waleed Road, PECHS area.', 6000, 32000, 'PKR 6,000-32,000/day (est.)', 'per_day', 5, 9, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [34] Rent A Car Pakistan (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Rent A Car Pakistan', 'car-rental', 'Tariq Road, PECHS', 'Karachi', 'Car rental in the Tariq Road, PECHS area.', 6000, 35000, 'PKR 6,000-35,000/day (est.)', 'per_day', 4.8, 109, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [35] AAA Rent A Car (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('AAA Rent A Car', 'car-rental', 'Tariq Road, PECHS', 'Karachi', 'Car rental in the Tariq Road, PECHS area.', 6000, 40000, 'PKR 6,000-40,000/day (est.)', 'per_day', 4.9, 52, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [36] Maritime Rent A Car (Tariq Road, PECHS, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Maritime Rent A Car', 'car-rental', 'Tariq Road, PECHS', 'Karachi', 'Car rental in the Tariq Road, PECHS area.', 5500, 32000, 'PKR 5,500-32,000/day (est.)', 'per_day', 5, 27, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [37] Karachi Rental Car - Clifton Branch (Clifton, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Karachi Rental Car - Clifton Branch', 'car-rental', 'Clifton', 'Karachi', 'Car rental in the Clifton area.', 7000, 45000, 'PKR 7,000-45,000/day (est.)', 'per_day', 5, 36, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [38] Rently Car Rental (Clifton, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Rently Car Rental', 'car-rental', 'Clifton', 'Karachi', 'Car rental in the Clifton area.', 8000, 50000, 'PKR 8,000-50,000/day (est.)', 'per_day', 4.6, 120, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [39] Best Way Rent a Car Service (Clifton, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Best Way Rent a Car Service', 'car-rental', 'Clifton', 'Karachi', 'Car rental in the Clifton area.', 6000, 35000, 'PKR 6,000-35,000/day (est.)', 'per_day', 5, 24, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [40] MK Rent a Car (Clifton, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('MK Rent a Car', 'car-rental', 'Clifton', 'Karachi', 'Car rental in the Clifton area.', 5500, 30000, 'PKR 5,500-30,000/day (est.)', 'per_day', 5, 9, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [41] IDA Car Rental Services (Clifton, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('IDA Car Rental Services', 'car-rental', 'Clifton', 'Karachi', 'Car rental in the Clifton area.', 7000, 40000, 'PKR 7,000-40,000/day (est.)', 'per_day', 5, 26, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [42] Yes Boss Rent a Car (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Yes Boss Rent a Car', 'car-rental', 'Gulshan-e-Iqbal', 'Karachi', 'Car rental in the Gulshan-e-Iqbal area.', 5500, 30000, 'PKR 5,500-30,000/day (est.)', 'per_day', 5, 79, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [43] KRC Karachi Rental Car (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('KRC Karachi Rental Car', 'car-rental', 'Gulshan-e-Iqbal', 'Karachi', 'Car rental in the Gulshan-e-Iqbal area.', 6500, 40000, 'PKR 6,500-40,000/day (est.)', 'per_day', 4.9, 37, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [44] Best Rent A Car - Gulshan-e-Jamal (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Best Rent A Car - Gulshan-e-Jamal', 'car-rental', 'Gulshan-e-Iqbal', 'Karachi', 'Car rental in the Gulshan-e-Iqbal area.', 5500, 32000, 'PKR 5,500-32,000/day (est.)', 'per_day', 5, 88, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [45] Royal Rent-a-Car (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Royal Rent-a-Car', 'car-rental', 'Gulshan-e-Iqbal', 'Karachi', 'Car rental in the Gulshan-e-Iqbal area.', 6000, 40000, 'PKR 6,000-40,000/day (est.)', 'per_day', 5, 6, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [46] Quick Rent A Car & Showroom (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Quick Rent A Car & Showroom', 'car-rental', 'Gulshan-e-Iqbal', 'Karachi', 'Car rental in the Gulshan-e-Iqbal area.', 5500, 30000, 'PKR 5,500-30,000/day (est.)', 'per_day', 5, 1, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [47] Anas Rent a Car Karachi (Federal B Area, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Anas Rent a Car Karachi', 'car-rental', 'Federal B Area', 'Karachi', 'Car rental in the Federal B Area area.', 5500, 35000, 'PKR 5,500-35,000/day (est.)', 'per_day', 4.9, 282, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [48] Al Fareed Rent a Car (Federal B Area, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Al Fareed Rent a Car', 'car-rental', 'Federal B Area', 'Karachi', 'Car rental in the Federal B Area area.', 5000, 28000, 'PKR 5,000-28,000/day (est.)', 'per_day', 4.9, 30, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [49] Ajaz Rent A Car (Federal B Area, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Ajaz Rent A Car', 'car-rental', 'Federal B Area', 'Karachi', 'Car rental in the Federal B Area area.', 5500, 40000, 'PKR 5,500-40,000/day (est.)', 'per_day', 4.8, 11, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [50] KTN Rent a Car (Federal B Area, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('KTN Rent a Car', 'car-rental', 'Federal B Area', 'Karachi', 'Car rental in the Federal B Area area.', 5000, 28000, 'PKR 5,000-28,000/day (est.)', 'per_day', 5, 48, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [51] Best Rent A Car - Ayesha Manzil (Federal B Area, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Best Rent A Car - Ayesha Manzil', 'car-rental', 'Federal B Area', 'Karachi', 'Car rental in the Federal B Area area.', 5000, 28000, 'PKR 5,000-28,000/day (est.)', 'per_day', 5, 5, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [52] Khan Car Rental (Malir Halt, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Khan Car Rental', 'car-rental', 'Malir Halt', 'Karachi', 'Car rental in the Malir Halt area.', 5000, 30000, 'PKR 5,000-30,000/day (est.)', 'per_day', 5, 21, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [53] Qumbrani Rent A Car (Malir, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Qumbrani Rent A Car', 'car-rental', 'Malir', 'Karachi', 'Car rental in the Malir area.', 4500, 20000, 'PKR 4,500-20,000/day (est.)', 'per_day', 5, 2, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [54] Prime Rides Rent a Car (Malir, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Prime Rides Rent a Car', 'car-rental', 'Malir', 'Karachi', 'Car rental in the Malir area.', 4500, 22000, 'PKR 4,500-22,000/day (est.)', 'per_day', 5, 6, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [55] Bilal Motors and Rent A Car (Malir Cantonment, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Bilal Motors and Rent A Car', 'car-rental', 'Malir Cantonment', 'Karachi', 'Car rental in the Malir Cantonment area.', 5500, 30000, 'PKR 5,500-30,000/day (est.)', 'per_day', 4.2, 13, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [56] Bin Shah Transport Malir (Malir, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Bin Shah Transport Malir', 'car-rental', 'Malir', 'Karachi', 'Car rental in the Malir area.', 4500, 22000, 'PKR 4,500-22,000/day (est.)', 'per_day', 4, 4, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Wedding Cars');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

-- [57] Karachi Luxury Rides (DHA Phase 5, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Karachi Luxury Rides', 'car-rental', 'DHA Phase 5', 'Karachi', 'Chauffeur-driven sedans and SUVs for Barat entries, airport transfers, and VIP guests.', 12000, 45000, 'From PKR 12,000/day', 'per_day', 4.8, 134, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://example.com/car-main.jpg', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Mercedes E-Class', 'Luxury', 'Petrol', TRUE);

-- [58] Royal Barat Fleet (Clifton, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Royal Barat Fleet', 'car-rental', 'Clifton', 'Karachi', 'Decorated luxury cars and SUV convoys for groom arrivals and Walima departures.', 18000, 65000, 'From PKR 18,000/day', 'per_day', 4.9, 98, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Range Rover Vogue', 'Luxury SUV', 'Petrol', TRUE);

-- [59] Gulshan Rent A Car (Gulshan-e-Iqbal, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Gulshan Rent A Car', 'car-rental', 'Gulshan-e-Iqbal', 'Karachi', 'Reliable family sedans, Hiace vans, and SUVs for wedding guests across East Karachi.', 6000, 28000, 'From PKR 6,000/day', 'per_day', 4.7, 185, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla Altis', 'Sedan', 'Petrol', TRUE);

-- [60] PECHS Chauffeur Services (PECHS, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('PECHS Chauffeur Services', 'car-rental', 'PECHS', 'Karachi', 'Punctual wedding car rentals with uniformed drivers and flexible multi-event hours.', 8500, 35000, 'From PKR 8,500/day', 'per_day', 4.8, 112, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Honda Civic RS', 'Sedan', 'Petrol', TRUE);

-- [61] Nazimabad Wedding Cars (North Nazimabad, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Nazimabad Wedding Cars', 'car-rental', 'North Nazimabad', 'Karachi', 'Affordable bridal cars and guest vans serving North Nazimabad and Nazimabad marquees.', 5500, 24000, 'From PKR 5,500/day', 'per_day', 4.6, 146, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Yaris', 'Sedan', 'Petrol', TRUE);

-- [62] Johar Fleet & Travels (Gulistan-e-Johar, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Johar Fleet & Travels', 'car-rental', 'Gulistan-e-Johar', 'Karachi', 'SUV and sedan rentals for Mehndi, Barat, and family airport pickups.', 7000, 32000, 'From PKR 7,000/day', 'per_day', 4.7, 129, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Fortuner', 'SUV', 'Diesel', TRUE);

-- [63] Bahadurabad Prestige Cars (Bahadurabad, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Bahadurabad Prestige Cars', 'car-rental', 'Bahadurabad', 'Karachi', 'Executive sedans and decorated bridal cars for central Karachi receptions.', 11000, 42000, 'From PKR 11,000/day', 'per_day', 4.8, 87, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://example.com/car-main.jpg', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Audi A6', 'Luxury', 'Petrol', TRUE);

-- [64] Cantt Executive Rentals (Malir Cantt, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Cantt Executive Rentals', 'car-rental', 'Malir Cantt', 'Karachi', 'Cantonment-based car hire offering clean SUVs and protocol convoys.', 9500, 38000, 'From PKR 9,500/day', 'per_day', 4.8, 76, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Prado TX', 'SUV', 'Petrol', TRUE);

-- [65] Shahrah-e-Faisal Car Hire (Shahrah-e-Faisal, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Shahrah-e-Faisal Car Hire', 'car-rental', 'Shahrah-e-Faisal', 'Karachi', '24/7 chauffeur service for out-of-town relatives and wedding day logistics.', 7500, 30000, 'From PKR 7,500/day', 'per_day', 4.7, 154, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Revo', 'SUV / Pickup', 'Diesel', TRUE);

-- [66] DHA Phase 8 Convoy Co. (DHA Phase 8, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('DHA Phase 8 Convoy Co.', 'car-rental', 'DHA Phase 8', 'Karachi', 'High-end wedding cars and matching SUVs for luxury Baraat processions.', 22000, 75000, 'From PKR 22,000/day', 'per_day', 4.9, 64, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Porsche Panamera', 'Luxury', 'Petrol', TRUE);

-- [67] Karsaz Van & Car Rental (Karsaz, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Karsaz Van & Car Rental', 'car-rental', 'Karsaz', 'Karachi', 'Coasters and Grand Cabin vans for transporting extended families to marquees.', 9000, 26000, 'From PKR 9,000/day', 'per_day', 4.6, 108, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Hiace Grand Cabin', 'Van', 'Diesel', TRUE);

-- [68] Tariq Road Bridal Motors (Tariq Road, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Tariq Road Bridal Motors', 'car-rental', 'Tariq Road', 'Karachi', 'Decorated sedans and SUVs available for half-day Nikkah and full-day Barat bookings.', 8000, 34000, 'From PKR 8,000/day', 'per_day', 4.7, 93, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Hyundai Sonata', 'Sedan', 'Petrol', TRUE);

-- [69] Saddar Classic & Modern Cars (Saddar, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Saddar Classic & Modern Cars', 'car-rental', 'Saddar', 'Karachi', 'Wedding car rentals combining vintage-style cruisers with modern executive sedans.', 14000, 48000, 'From PKR 14,000/day', 'per_day', 4.7, 71, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://example.com/car-main.jpg', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Mercedes C-Class', 'Luxury', 'Petrol', TRUE);

-- [70] Korangi Family Travels (Korangi, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Korangi Family Travels', 'car-rental', 'Korangi', 'Karachi', 'Budget-friendly cars and vans for wedding errands, guests, and local events.', 5000, 20000, 'From PKR 5,000/day', 'per_day', 4.5, 118, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Suzuki Cultus / Sedan', 'Economy', 'Petrol', TRUE);

-- [71] Scheme 33 Event Fleet (Scheme 33, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Scheme 33 Event Fleet', 'car-rental', 'Scheme 33', 'Karachi', 'SUVs and vans tailored for farmhouse Mehndis and large family convoys.', 8500, 33000, 'From PKR 8,500/day', 'per_day', 4.6, 82, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 3),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Kia Sportage', 'SUV', 'Petrol', TRUE);

-- [72] Boat Basin Chauffeurs (Boat Basin, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Boat Basin Chauffeurs', 'car-rental', 'Boat Basin', 'Karachi', 'Upscale car hire for Clifton and Boat Basin weddings with floral ribbon options.', 13000, 46000, 'From PKR 13,000/day', 'per_day', 4.8, 59, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 2),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 3),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'BMW 5 Series', 'Luxury', 'Petrol', TRUE);

-- [73] Bahria Town Wedding Rides (Bahria Town Karachi, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Bahria Town Wedding Rides', 'car-rental', 'Bahria Town Karachi', 'Karachi', 'Dedicated cars and vans covering Bahria Town, M9, and city-to-airport transfers.', 9000, 36000, 'From PKR 9,000/day', 'per_day', 4.8, 77, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', TRUE, 0),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 1),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 2),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 3),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Fortuner Legender', 'SUV', 'Diesel', TRUE);

-- [74] FB Area Car Rentals (Federal B Area, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('FB Area Car Rentals', 'car-rental', 'Federal B Area', 'Karachi', 'Dependable sedans and family vans for multi-day wedding schedules.', 6000, 25000, 'From PKR 6,000/day', 'per_day', 4.6, 139, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', TRUE, 0),
(@vendor_id, 'https://example.com/car-main.jpg', FALSE, 1),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 2),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Honda Civic', 'Sedan', 'Petrol', TRUE);

-- [75] Clifton Elite Fleet (Clifton Block 4, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Clifton Elite Fleet', 'car-rental', 'Clifton Block 4', 'Karachi', 'Chauffeur-driven luxury vehicles for bridal pickups, photoshoots, and receptions.', 19000, 68000, 'From PKR 19,000/day', 'per_day', 4.9, 53, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://example.com/car-main.jpg', TRUE, 0),
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', FALSE, 1),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Mercedes S-Class', 'Luxury', 'Petrol', TRUE);

-- [76] Malir & Airport Car Hire (Model Colony, Malir, Karachi)
INSERT INTO vendors (name, category, location, city, about, price_min, price_max, price_label, price_unit, rating, review_count, is_verified, is_recommended) VALUES ('Malir & Airport Car Hire', 'car-rental', 'Model Colony, Malir', 'Karachi', 'Fast-dispatch rentals near the airport for guests arriving from Lahore, Islamabad, and abroad.', 6500, 27000, 'From PKR 6,500/day', 'per_day', 4.7, 101, TRUE, TRUE);
SET @vendor_id = LAST_INSERT_ID();
INSERT INTO vendor_images (vendor_id, image_url, is_main, sort_order) VALUES
(@vendor_id, 'https://htsrentacar.com/wp-content/uploads/2026/07/Fortuner-Image-For-Barat.png', TRUE, 0),
(@vendor_id, 'https://www.theweddingandevent.com/blob-uploads/1778846084408-luxury-suv-decorated-for-wedding-202605151552.jpeg', FALSE, 1),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-in-Delhi-Elegant-Rides-for-Your-Big-Day.jpg', FALSE, 2),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/09/Luxury-Wedding-Car-Rental-Make-Your-Big-Day-Arrive-in-Style.jpg', FALSE, 3),
(@vendor_id, 'https://www.ktcindia.com/wp-content/uploads/2026/06/Wedding-Transportation.webp', FALSE, 4);
INSERT INTO vendor_tags (vendor_id, tag) VALUES (@vendor_id, 'Car Rental'), (@vendor_id, 'Verified Partner');
INSERT INTO vendor_amenities (vendor_id, amenity) VALUES (@vendor_id, 'Professional Chauffeur'), (@vendor_id, 'Decorated Vehicle'), (@vendor_id, 'Airport Pickup');
INSERT INTO car_rental_details (vendor_id, car_model, car_type, fuel_type, with_driver) VALUES (@vendor_id, 'Toyota Corolla', 'Sedan', 'Petrol', TRUE);

COMMIT;