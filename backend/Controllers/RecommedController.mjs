import { getVenueDetails } from '../Models/vendor.model.mjs';
import { findProfileByUserId } from '../Models/profile.model.mjs';
import { getEventsByProfileId } from '../Models/event.model.mjs';

// share = part of the total budget; change these as you like
const RULES = {
  venue:        { share: 0.40, perHead: true },
  catering:     { share: 0.30, perHead: true },
  photography:  { share: 0.10, perHead: false },
  decor:        { share: 0.10, perHead: false },
  makeup:       { share: 0.05, perHead: false },
  'car-rental': { share: 0.05, perHead: false },
};

const ANY_AREA = []; // add 'car-rental' here if it shouldn't filter by area

export const recommendVendors = async (category, vendors, userId) => {
  const rule = RULES[category];
  const profile = await findProfileByUserId(userId);
  if (!rule || !profile) return { recommended: [], reason: 'no-profile' };

  const events = await getEventsByProfileId(profile.id);
 const chosen = JSON.parse(profile.services || '[]');
const selected = chosen.length ? chosen : Object.keys(RULES);
if (!selected.includes(category)) {
  return { recommended: [], reason: 'not-selected' };
}

const totalShare = selected.reduce((sum, c) => sum + (RULES[c]?.share || 0), 0);
let limit = (profile.total_budget * rule.share / totalShare) / (events.length || 1);
if (rule.perHead) limit /= profile.guest_count;

  const areas = (profile.area || '').toLowerCase()
    .split(',').map((a) => a.trim()).filter(Boolean);

  const inArea = !areas.length || ANY_AREA.includes(category)
    ? vendors
    : vendors.filter((v) =>
        areas.some((a) => (v.location || '').toLowerCase().includes(a)));

  if (!inArea.length) {
    return { recommended: [], reason: 'no-area', area: profile.area };
  }

  const matches = await Promise.all(inArea.map(async (vendor) => {
    const price = Number(vendor.price_min);
    if (price && price > limit * 1.2) return null;

    if (category === 'venue') {
      const details = (await getVenueDetails(vendor.id)) || {};
      const capacity = Number(details.capacity_max);
      if (capacity && capacity < profile.guest_count) return null;
    }

    const withinBudget = price && price <= limit ? 1 : 0;
    return { vendor, withinBudget, rating: Number(vendor.rating || 0) };
  }));

  const recommended = matches
    .filter(Boolean)
    .sort((a, b) => b.withinBudget - a.withinBudget || b.rating - a.rating)
    .slice(0, 3)
    .map((m) => m.vendor);

  return {
    recommended,
    reason: recommended.length ? null : 'no-match',
    area: profile.area,
  };
};