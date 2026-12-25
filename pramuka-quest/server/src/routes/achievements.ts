import { Router } from "express";
import { ACHIEVEMENTS } from "../data.js";

const router = Router();

router.get("/", (_req, res) => {
  res.json({ data: ACHIEVEMENTS, total: ACHIEVEMENTS.length });
});

export default router;
