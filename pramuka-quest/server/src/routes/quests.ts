import { Router } from "express";

const router = Router();

const QUESTS = [
  { id: "q1", type: "daily", title: "Baca 1 artikel", xpReward: 10, targetCount: 1, actionKey: "read_article" },
  { id: "q2", type: "daily", title: "Pelajari 1 SKU", xpReward: 20, targetCount: 1, actionKey: "learn_sku" },
  { id: "q3", type: "daily", title: "Jawab 5 soal", xpReward: 30, targetCount: 5, actionKey: "answer_quiz" },
  { id: "q4", type: "daily", title: "Pelajari 1 teknik", xpReward: 15, targetCount: 1, actionKey: "learn_technique" },
  { id: "q5", type: "weekly", title: "Baca 5 artikel", xpReward: 100, targetCount: 5, actionKey: "read_article" },
  { id: "q6", type: "weekly", title: "Selesaikan 3 materi", xpReward: 100, targetCount: 3, actionKey: "complete_material" },
];

router.get("/", (_req, res) => {
  res.json({ data: QUESTS });
});

router.post("/:id/complete", (req, res) => {
  res.json({
    data: {
      questId: req.params.id,
      completedAt: new Date().toISOString(),
      xpAwarded: 25,
    },
  });
});

export default router;
