import { Router } from "express";

const router = Router();

router.get("/", (req, res) => {
  const scope = String(req.query.scope || "global");
  const period = String(req.query.period || "week");
  res.json({
    data: {
      scope,
      period,
      entries: [
        { rank: 1, username: "budi_scout", xp: 3200 },
        { rank: 2, username: "siti_pramuka", xp: 2980 },
        { rank: 3, username: "andi_explorer", xp: 2450 },
      ],
    },
  });
});

export default router;
