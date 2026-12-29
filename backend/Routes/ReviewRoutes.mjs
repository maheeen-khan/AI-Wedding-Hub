import express from "express";
import pool from "../DB/dbConnection.mjs";
import { verifyToken, requireRole } from "../Middlewares/userAuth.mjs";

const router = express.Router();

router.get("/:vendorId", async (req, res) => {
  try {
    const [rows] = await pool.query(
      `SELECT id, reviewer_name, event_type, rating, comment, created_at
       FROM reviews WHERE vendor_id = ? ORDER BY created_at DESC`,
      [req.params.vendorId]
    );
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: "Server error" });
  }
});

router.post("/:vendorId", verifyToken, requireRole("client"), async (req, res) => {
  const { vendorId } = req.params;
  const rating = Number(req.body.rating);
  const comment = (req.body.comment || "").trim();
  const eventType = req.body.event_type || null;

  if (!Number.isInteger(rating) || rating < 1 || rating > 5 || !comment || comment.length > 1000) {
    return res.status(400).json({ message: "Give a rating from 1 to 5 and a comment (max 1000 characters)" });
  }

  try {
    const [[user]] = await pool.query("SELECT full_name FROM users WHERE id = ?", [req.user.id]);
    const [[vendor]] = await pool.query("SELECT id FROM vendors WHERE id = ?", [vendorId]);
    if (!user || !vendor) return res.status(404).json({ message: "User or vendor not found" });

    await pool.query(
      `INSERT INTO reviews (vendor_id, user_id, reviewer_name, event_type, rating, comment)
       VALUES (?, ?, ?, ?, ?, ?)`,
      [vendorId, req.user.id, user.full_name, eventType, rating, comment]
    );

    await pool.query(
      `UPDATE vendors SET
         rating = (SELECT ROUND(AVG(rating), 1) FROM reviews WHERE vendor_id = ?),
         review_count = (SELECT COUNT(*) FROM reviews WHERE vendor_id = ?)
       WHERE id = ?`,
      [vendorId, vendorId, vendorId]
    );
    res.status(201).json({ message: "Review added" });
  } catch (err) {
    if (err.code === "ER_DUP_ENTRY") {
      return res.status(409).json({ message: "You have already reviewed this vendor" });
    }
    console.error(err);
    res.status(500).json({ message: "Server error" });
  }
});

export default router;