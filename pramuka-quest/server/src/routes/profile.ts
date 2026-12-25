import { Router } from "express";
import { requireAuth, type AuthedRequest } from "../middleware/auth.js";

const router = Router();

router.get("/me", requireAuth, (req: AuthedRequest, res) => {
  res.json({
    data: {
      id: req.auth!.userId,
      username: "pramuka_muda",
      fullName: "Pramuka Muda",
      golongan: "penggalang",
      xp: 2450,
      level: 8,
      levelName: "Petualang",
      streakDays: 12,
      skuProgress: 80,
      skkProgress: 60,
    },
  });
});

export default router;
