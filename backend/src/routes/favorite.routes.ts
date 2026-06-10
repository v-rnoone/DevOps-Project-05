import { Router } from "express";

import {
  addFavorite,
  getFavorites,
  deleteFavorite
} from "../controllers/favorite.controller";

import { authenticate } from "../middleware/auth.middleware";

const router = Router();

router.post("/", authenticate, addFavorite);
router.get("/", authenticate, getFavorites);
router.delete("/:id", authenticate, deleteFavorite);

export default router;