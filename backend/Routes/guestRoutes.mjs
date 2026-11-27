import express from 'express';
import { getGuests } from '../Controllers/guestController.mjs';
const router = express.Router();
router.get('/:userId', getGuests);
export default router;