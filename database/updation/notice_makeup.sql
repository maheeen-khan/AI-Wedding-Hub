ALTER TABLE makeup_details
ADD COLUMN important_notice TEXT;

UPDATE makeup_details
SET important_notice = 'A 50% non-refundable deposit is required to secure the booking.'
WHERE vendor_id = 13;

UPDATE makeup_details
SET important_notice = 'A trial session is recommended before bridal bookings to finalize the desired makeup look and products. Trial charges are separate and non-refundable.'
WHERE vendor_id = 14;

UPDATE makeup_details
SET important_notice = 'Clients are requested to arrive with a clean, makeup-free face. Any additional services or last-minute changes may incur extra charges.'
WHERE vendor_id = 15;

