import { Router } from "express";
import { requireAuth, requireRole } from "../middleware/auth.js";
import { allUsers } from "../store.js";

const router = Router();

router.use(requireAuth, requireRole("admin", "super_admin"));

router.get("/stats", (_req, res) => {
  const users = allUsers();
  const weekAgo = Date.now() - 7 * 86400000;
  res.json({
    data: {
      totalUsers: users.length,
      activeUsers7d: users.filter((u) => new Date(u.lastActiveAt).getTime() >= weekAgo).length,
      totalXp: users.reduce((sum, u) => sum + u.xp, 0),
      questClaims: users.reduce((sum, u) => sum + u.questClaims.length, 0),
      quizSessions: users.reduce((sum, u) => sum + u.quiz.sessions, 0),
      quizAnswered: users.reduce((sum, u) => sum + u.quiz.answered, 0),
      syncedUsers: users.filter((u) => u.progress).length,
    },
  });
});

export default router;
