USE weddingwala;

-- 4. VENDORS (main table for all 6 types)
CREATE TABLE vendors (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  category ENUM(
    'venue',
    'catering', 
    'photography',
    'decor',
    'makeup',
    'car-rental'
  ) NOT NULL,
  location VARCHAR(200),
  city VARCHAR(100) DEFAULT 'Karachi',
  about TEXT,
  price_min DECIMAL(10,2),
  price_max DECIMAL(10,2),
  price_label VARCHAR(100),
  rating DECIMAL(3,2) DEFAULT 0,
  review_count INT DEFAULT 0,
  is_verified BOOLEAN DEFAULT FALSE,
  is_recommended BOOLEAN DEFAULT FALSE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE vendors
  ADD COLUMN user_id INT NOT NULL,
  ADD FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;

-- 5. VENDOR IMAGES
CREATE TABLE vendor_images (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL,
  image_url VARCHAR(500) NOT NULL,
  is_main BOOLEAN DEFAULT FALSE,
  sort_order INT DEFAULT 0,
  FOREIGN KEY (vendor_id) 
    REFERENCES vendors(id) ON DELETE CASCADE
);

-- 6. VENDOR TAGS
CREATE TABLE vendor_tags (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL,
  tag VARCHAR(100) NOT NULL,
  FOREIGN KEY (vendor_id) 
    REFERENCES vendors(id) ON DELETE CASCADE
);

-- 7. VENDOR AMENITIES
CREATE TABLE vendor_amenities (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL,
  amenity VARCHAR(150) NOT NULL,
  FOREIGN KEY (vendor_id) 
    REFERENCES vendors(id) ON DELETE CASCADE
);

-- 8. VENUE DETAILS
CREATE TABLE venue_details (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL UNIQUE,
  venue_type VARCHAR(100),
  capacity_min INT,
  capacity_max INT,
  parking_slots INT,
  catering_policy VARCHAR(100),
  FOREIGN KEY (vendor_id) 
    REFERENCES vendors(id) ON DELETE CASCADE
);





-- CATERING DETAILS
CREATE TABLE catering_details (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL UNIQUE,
  min_pax INT,
  service_type VARCHAR(100),
  buffet_live VARCHAR(100),
  staffing_notice VARCHAR(100),
  FOREIGN KEY (vendor_id)
    REFERENCES vendors(id) ON DELETE CASCADE
);

-- MENU PACKAGES
CREATE TABLE menu_packages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL,
  name VARCHAR(100),
  profile TEXT,
  price VARCHAR(100),
  is_highlighted BOOLEAN DEFAULT FALSE,
  sort_order INT DEFAULT 0,
  FOREIGN KEY (vendor_id)
    REFERENCES vendors(id) ON DELETE CASCADE
);

-- EVENT ADD-ONS
CREATE TABLE event_addons (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL,
  addon_name VARCHAR(150),
  price VARCHAR(100),
  FOREIGN KEY (vendor_id)
    REFERENCES vendors(id) ON DELETE CASCADE
);


CREATE TABLE photography_details (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL UNIQUE,
  coverage_type VARCHAR(100),
  delivery_days INT,
  team_size INT,
  equipment VARCHAR(200),
  FOREIGN KEY (vendor_id)
    REFERENCES vendors(id) ON DELETE CASCADE
);


CREATE TABLE decor_details (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL UNIQUE,
  decor_type VARCHAR(100),
  theme VARCHAR(100),
  FOREIGN KEY (vendor_id)
    REFERENCES vendors(id) ON DELETE CASCADE
);


CREATE TABLE makeup_details (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL UNIQUE,
  artist_type VARCHAR(100),
  experience_years INT,
  FOREIGN KEY (vendor_id)
    REFERENCES vendors(id) ON DELETE CASCADE
);

CREATE TABLE car_rental_details (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL UNIQUE,
  car_model VARCHAR(100),
  car_type VARCHAR(100),
  fuel_type VARCHAR(50),
  with_driver BOOLEAN DEFAULT TRUE,
  FOREIGN KEY (vendor_id)
    REFERENCES vendors(id) ON DELETE CASCADE
);


CREATE TABLE faqs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL,
  question TEXT NOT NULL,
  answer TEXT NOT NULL,
  sort_order INT DEFAULT 0,
  FOREIGN KEY (vendor_id)
    REFERENCES vendors(id) ON DELETE CASCADE
);

CREATE TABLE reviews (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL,
  user_id INT,
  reviewer_name VARCHAR(100),
  event_type VARCHAR(100),
  rating INT CHECK (rating BETWEEN 1 AND 5),
  comment TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (vendor_id)
    REFERENCES vendors(id) ON DELETE CASCADE,
  FOREIGN KEY (user_id)
    REFERENCES users(id) ON DELETE SET NULL
);


CREATE TABLE bookings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  vendor_id INT NOT NULL,
  user_id INT NOT NULL,
  couple_name VARCHAR(150) NOT NULL,
  event_type VARCHAR(100),
  event_date DATE,
  guests INT,
  note VARCHAR(255),
  status ENUM('pending', 'confirmed', 'declined', 'completed') DEFAULT 'pending',
  price DECIMAL(10,2) DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (vendor_id) REFERENCES vendors(id) ON DELETE CASCADE,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);





ALTER TABLE vendors 
ADD COLUMN capacity VARCHAR(50) AFTER location;
UPDATE vendors SET capacity = '300-1000' WHERE id = 1;
UPDATE vendors SET capacity = '300-1000' WHERE id = 2;
UPDATE vendors SET capacity = '400-800'  WHERE id = 3;

ALTER TABLE vendors
  MODIFY category ENUM('venue','catering','photography','decor','makeup','car-rental','henna') NOT NULL,
  ADD COLUMN price_unit ENUM('per_head','per_day','per_event') DEFAULT 'per_event';

UPDATE vendors SET price_unit='per_head' WHERE category IN ('venue','catering','henna');
UPDATE vendors SET price_unit='per_day'  WHERE category IN ('photography','car-rental');
UPDATE vendors SET price_unit='per_event' WHERE category IN ('decor','makeup');


-- chat_messages is AI chat message
CREATE TABLE chat_messages ( 
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  chat_id VARCHAR(36) NOT NULL,
  role ENUM('user','assistant') NOT NULL,
  content TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
ALTER TABLE chat_messages ADD COLUMN vendors JSON NULL;
SELECT id, name, category, price_unit, price_min FROM vendors WHERE category = 'venue';
ALTER TABLE vendors MODIFY user_id INT NULL;
DELETE FROM vendors;
ALTER TABLE vendors AUTO_INCREMENT = 1;
ALTER TABLE vendors ADD COLUMN capacity VARCHAR(50) AFTER location;


USE weddingwala;

-- One conversation per (client, vendor) pair
CREATE TABLE conversations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  client_id INT NOT NULL,            -- users.id of the client
  vendor_id INT NOT NULL,            -- vendors.id
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uniq_client_vendor (client_id, vendor_id),
  FOREIGN KEY (client_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (vendor_id) REFERENCES vendors(id) ON DELETE CASCADE
);

-- Messages inside a conversation. sender_id is a users.id
-- (the client's user id, or the vendor owner's user id).
CREATE TABLE messages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  conversation_id INT NOT NULL,
  sender_id INT NOT NULL,
  content TEXT NOT NULL,
  is_read BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_conversation (conversation_id, id),
  FOREIGN KEY (conversation_id) REFERENCES conversations(id) ON DELETE CASCADE,
  FOREIGN KEY (sender_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Payments recorded against a booking
CREATE TABLE payments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  booking_id INT NOT NULL,
  vendor_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  status ENUM('pending','paid','refunded') DEFAULT 'pending',
  paid_on DATE NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_vendor (vendor_id),
  FOREIGN KEY (booking_id) REFERENCES bookings(id) ON DELETE CASCADE,
  FOREIGN KEY (vendor_id) REFERENCES vendors(id) ON DELETE CASCADE
);