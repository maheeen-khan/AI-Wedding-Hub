import express from 'express';
import {
  getVendors,
  getVendorProfile,
  getMyProfile,
  registerBusiness,
} from '../../Controllers/vendorController.mjs';
import { verifyToken } from "../../Middlewares/tokenVerification.mjs";
import { requireRole } from "../../Middlewares/requireRole.mjs";
import { upload } from "../../Middlewares/upload.mjs";

const router = express.Router();

router.get('/profile', verifyToken, requireRole('vendor'), getMyProfile);

router.post(
  "/register-business",
  verifyToken,
  requireRole('vendor'),
  upload.fields([
    { name: "cover_image", maxCount: 1 },
    { name: "gallery_images", maxCount: 6 },
  ]),
  registerBusiness
);

// public routes — no auth needed, unchanged
const optionalToken = (req, res, next) => {
  if (req.headers.authorization) {
    return verifyToken(req, res, next); // logged in: check the token
  }
  next(); // not logged in: still show venues
};

router.get('/:category', optionalToken, getVendors);
router.get('/:category/:id', getVendorProfile);

export default router;