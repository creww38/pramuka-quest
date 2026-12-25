import { Router } from "express";
import { requireAuth, type AuthedRequest } from "../middleware/auth.js";

const router = Router();

router.post("/", requireAuth, (req: AuthedRequest, res) => {
  const changes = Array.isArray(req.body?.changes) ? req.body.changes : [];
  const results = changes.map((c: any) => ({
    id: c.id,
    status: "accepted",
    syncedAt: new Date().toISOString(),
  }));
  res.json({ data: { accepted: results.length, results } });
});

export default router;
