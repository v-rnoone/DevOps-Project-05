import { Router } from "express";

import {
  addWatchlist,
  getWatchlist,
  deleteWatchlist
} from "../controllers/watchlist.controller";

import { authenticate } from "../middleware/auth.middleware";

const router = Router();

router.post("/", authenticate, addWatchlist);
router.get("/", authenticate, getWatchlist);
router.delete("/:id", authenticate, deleteWatchlist);

export default router;