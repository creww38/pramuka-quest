import { Router } from "express";
import { requireAuth, requireRole } from "../middleware/auth.js";

const router = Router();

router.use(requireAuth, requireRole("admin", "super_admin"));

router.get("/stats", (_req, res) => {
  res.json({
    data: {
      totalUsers: 128,
      activeUsers: 45,
      articlesRead: 890,
      skuCompleted: 210,
      skkCompleted: 95,
      quizAttempts: 430,
      xpEarned: 128900,
      achievementsUnlocked: 320,
    },
  });
});

export default router;
