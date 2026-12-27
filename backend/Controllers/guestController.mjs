import db from '../DB/dbConnection.mjs';
import { randomUUID } from 'node:crypto';
// Get all guests for a user
export const getGuests = async (req, res) => {
  try {
    const userId = req.user.id;

    const [rows] = await db.query(
      `SELECT * FROM guests WHERE user_id = ? ORDER BY id DESC`,
      [userId]
    );

    res.json({ success: true, data: rows });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

// Add one guest
export const addGuest = async (req, res) => {
  try {
    const { name, phone, group_name } = req.body;
    const userId = req.user.id;

    if (!userId || !name?.trim() || !phone?.trim()) {
      return res.status(400).json({
        success: false,
        message: 'User ID, name and phone are required.'
      });
    }
const [database] = await db.query(
  'SELECT DATABASE() AS database_name'
);

console.log('Backend database:', database[0].database_name);
console.log('Guest request:', req.body);

    const [result] = await db.query(
      `INSERT INTO guests
       (user_id, name, phone, group_name)
       VALUES (?, ?, ?, ?)`,
      [
        userId,
        name.trim(),
        phone.trim(),
        group_name === 'friend' ? 'friend' : 'family'
      ]
    );

    if (result.affectedRows === 0) {
      return res.status(409).json({
        success: false,
        message: 'This guest already exists.'
      });
    }

    const [rows] = await db.query(
      'SELECT * FROM guests WHERE id = ?',
      [result.insertId]
    );

    res.status(201).json({
      success: true,
      message: 'Guest added successfully.',
      data: rows[0]
    });
  } catch (error) {
  if (error.code === "ER_DUP_ENTRY") {
    return res.status(409).json({
      success: false,
      message: "This phone number is already added to your guest list. Please use a different number."
    });
  }

  console.error("Add guest error:", error);

  return res.status(500).json({
    success: false,
    message: "Unable to add guest. Please try again."
  });
}
};

// Import multiple guests from CSV
export const importGuests = async (req, res) => {
  try {
    const { guests, fileName } = req.body;
const userId = req.user.id;
const batchId = randomUUID();
console.log("Import request body:", req.body);
console.log("Import user ID:", userId);
console.log("CSV filename:", fileName);
console.log("Guests:", guests);
    if (!userId || !fileName?.trim() || !Array.isArray(guests) || guests.length === 0) {
      return res.status(400).json({
        success: false,
        message: 'User ID and guest list are required.'
      });
    }

    const connection = await db.getConnection();

    try {
      await connection.beginTransaction();

      let added = 0;
      let skipped = 0;

      for (const guest of guests) {
        if (!guest.name?.trim() || !guest.phone?.trim()) {
          skipped++;
          continue;
        }

        const [result] = await connection.query(
  `INSERT IGNORE INTO guests
(user_id, name, phone, group_name, import_batch_id)
VALUES (?, ?, ?, ?, ?)`,
  [
    userId,
    guest.name,
    guest.phone,
    guest.group_name || 'family',
    batchId
  ]
);

        if (result.affectedRows > 0) {
          added++;
        } else {
          skipped++;
        }
      }

            // Save uploaded CSV filename in database
      if (added > 0) {
        await connection.query(
          `INSERT INTO guest_import_batches (id, user_id, file_name)
           VALUES (?, ?, ?)`,
          [batchId, userId, fileName]
        );
      }

      await connection.commit();

      res.json({
        success: true,
        message: 'CSV import completed.',
        added,
        skipped,
        batchId
      });
    } catch (error) {
      await connection.rollback();
      throw error;
    } finally {
      connection.release();
    }
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};

export const getImportedFiles = async (req, res) => {
  try {
    const userId = req.user.id;

    const [rows] = await db.query(
      `SELECT id AS batchId, file_name AS fileName, created_at
       FROM guest_import_batches
       WHERE user_id = ?
       ORDER BY created_at DESC`,
      [userId]
    );

    return res.status(200).json({
      success: true,
      data: rows
    });

  } catch (error) {
    console.error(error);

    return res.status(500).json({
      success: false,
      message: "Failed to load imported files."
    });
  }
};

export const deleteImportedGuests = async (req, res) => {
  try {
    const userId = req.user.id;
    const { batchId } = req.params;

    const [result] = await db.query(
      `DELETE FROM guests
       WHERE user_id = ? AND import_batch_id = ?`,
      [userId, batchId]
    );
    await db.query(
  `DELETE FROM guest_import_batches
   WHERE id = ? AND user_id = ?`,
  [batchId, userId]
);

    return res.status(200).json({
      success: true,
      message: "Imported guests deleted successfully.",
      deleted: result.affectedRows
    });

  } catch (error) {
    console.error("Delete imported guests error:", error);

    return res.status(500).json({
      success: false,
      message: "Failed to delete imported guests."
    });
  }
};
