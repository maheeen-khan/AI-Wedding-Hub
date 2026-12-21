import express from 'express';
import {
  getGuests,
  addGuest,
  importGuests,
  deleteImportedGuests,
  getImportedFiles
} from '../Controllers/guestController.mjs';

import { verifyToken } from '../Middlewares/tokenVerification.mjs';

const router = express.Router();

router.get('/', verifyToken, getGuests);
router.post('/', verifyToken, addGuest);
router.post('/import', verifyToken, importGuests);
router.delete('/import/:batchId', verifyToken, deleteImportedGuests);
router.get('/import', verifyToken, getImportedFiles);

export default router;
