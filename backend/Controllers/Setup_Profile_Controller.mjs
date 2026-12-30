import db from '../DB/db.mjs'; // use the same import as vendor.model.mjs

export async function getWeddingProfile(userId) {
  const [rows] = await db.query('SELECT * FROM Wedding_profiles WHERE user_id = ?', [userId]);
  return rows[0] || null;
}

export async function saveWeddingProfile(req, res) {
  const b = req.body;
  if (!b.wedding_date || !b.total_budget || !b.guest_count) {
    return res.status(400).json({ message: 'Date, budget and guests are required' });
  }
  const data = {
    user_id: req.user.id,
    bride_name: b.bride_name, groom_name: b.groom_name,
    wedding_date: b.wedding_date, city: b.city, area: b.area,
    total_budget: b.total_budget, guest_count: b.guest_count,
    events: JSON.stringify(b.events || []),
  };
  try {
    await db.query('INSERT INTO Wedding_profiles SET ? ON DUPLICATE KEY UPDATE ?', [data, data]);
    res.json({ message: 'Profile saved' });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Could not save profile' });
  }
}