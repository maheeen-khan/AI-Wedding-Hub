import db from '../DB/dbConnection.mjs';

export const getGuests = async (req, res) => {
  try {
    const { userId } = req.params;
    const [rows] = await db.query(
      `SELECT * FROM guests WHERE user_id = ?`,
      [userId]
    );
    res.json({ success: true, data: rows });
  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
};