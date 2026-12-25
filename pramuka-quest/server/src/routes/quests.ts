import { Router } from "express";
import { QUESTS } from "../data.js";
import { requireAuth, type AuthedRequest } from "../middleware/auth.js";
import { levelOf, saveStore, touchUser } from "../store.js";

const router = Router();

function periodKey(type: string, d = new Date()) {
  if (type === "daily") {
    return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}-${String(d.getDate()).padStart(2, "0")}`;
  }
  const date = new Date(Date.UTC(d.getFullYear(), d.getMonth(), d.getDate()));
  const day = date.getUTCDay() || 7;
  date.setUTCDate(date.getUTCDate() + 4 - day);
  const yearStart = new Date(Date.UTC(date.getUTCFullYear(), 0, 1));
  const week = Math.ceil(((date.getTime() - yearStart.getTime()) / 86400000 + 1) / 7);
  return `${date.getUTCFullYear()}-W${String(week).padStart(2, "0")}`;
}

router.get("/", (req, res) => {
  const type = String(req.query.type || "");
  const items = type ? QUESTS.filter((q) => q.type === type) : QUESTS;
  res.json({ data: items, total: items.length });
});

router.post("/:id/complete", requireAuth, (req: AuthedRequest, res) => {
  const quest = QUESTS.find((q) => q.id === req.params.id);
  if (!quest) return res.status(404).json({ error: "Quest tidak ditemukan" });

  const claimKey = `${quest.id}@${periodKey(quest.type)}`;
  if (req.user!.questClaims.includes(claimKey)) {
    return res.status(409).json({ error: "Quest ini sudah diklaim pada periode ini" });
  }
  req.user!.questClaims.push(claimKey);
  req.user!.xp += quest.xpReward;
  touchUser(req.user!);
  saveStore();
  const level = levelOf(req.user!.xp);
  res.json({
    data: {
      questId: quest.id,
      completedAt: new Date().toISOString(),
      xpAwarded: quest.xpReward,
      totalXp: req.user!.xp,
      level: level.level,
      levelName: level.name,
    },
  });
});

export default router;
