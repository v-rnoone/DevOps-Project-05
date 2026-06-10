import { Router } from "express";
console.log("user.routes.ts loaded");
import { getProfile } from "../controllers/user.controller";
import { authenticate } from "../middleware/auth.middleware";

const router = Router();

router.get("/me", authenticate, getProfile);

export default router;

router.get("/ping", (_req, res) => {
  res.json({
    message: "user route works"
  });
});