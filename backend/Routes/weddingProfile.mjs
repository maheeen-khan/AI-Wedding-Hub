import { Router } from "express";
import db from "../config/db.mjs"; // change to your existing DB file

const router = Router();

router.post("/", async (req, res, next) => {
  const { brideName, groomName, date, city, area, events, budget, guests } = req.body;

  if (!brideName || !groomName || !date || !city || !events?.length || !budget || !guests) {
    return res.status(400).json({ message: "Please fill all required fields" });
  }

  try {
    const [result] = await db.query(
      `INSERT INTO wedding_profiles
       (bride_name, groom_name, wedding_date, city, area, events, budget, guests)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
      [brideName, groomName, date, city, area || null, JSON.stringify(events),
       Number(String(budget).replace(/,/g, "")), Number(guests)]
    );
    res.status(201).json({ id: result.insertId });
  } catch (err) {
    next(err);
  }
});

export default router;