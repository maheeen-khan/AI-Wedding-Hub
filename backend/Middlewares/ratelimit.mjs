// Simple in-memory limiter: max N requests per window, per user (or per IP if not logged in)
const hits = new Map();

export const rateLimit = ({ windowMs = 60_000, max = 10 } = {}) => {
  // clean old entries every minute so the map doesn't grow forever
  setInterval(() => {
    const now = Date.now();
    for (const [key, rec] of hits) if (now > rec.resetAt) hits.delete(key);
  }, 60_000).unref();

  return (req, res, next) => {
    const key = req.user?.id ?? req.ip;
    const now = Date.now();
    let rec = hits.get(key);

    if (!rec || now > rec.resetAt) {
      rec = { count: 0, resetAt: now + windowMs };
      hits.set(key, rec);
    }

    rec.count++;
    if (rec.count > max) {
      const wait = Math.ceil((rec.resetAt - now) / 1000);
      return res.status(429).json({
        reply: `You're sending messages too fast. Please wait ${wait} seconds and try again.`,
        vendors: [],
      });
    }
    next();
  };
};