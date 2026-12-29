import { Router } from 'express';
import { verifyToken } from '../Middlewares/tokenVerification.mjs';
import {
  createWeddingProfile,
  getWeddingProfile,
  updateWeddingProfile,
} from '../Controllers/profileController.mjs';

const router = Router();
router.use(verifyToken);

router.post('/', verifyToken, createWeddingProfile);
router.get('/', verifyToken, getWeddingProfile);
router.put('/', verifyToken, updateWeddingProfile);

export default router;