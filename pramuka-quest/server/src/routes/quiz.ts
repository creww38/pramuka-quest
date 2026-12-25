import { Router } from "express";

const router = Router();

router.post("/:id/submit", (req, res) => {
  const { answers = [] } = req.body || {};
  const total = answers.length || 10;
  const correct = Math.min(total, answers.filter((a: any) => a.correct).length || 8);
  const xp = correct * 5;
  res.json({
    data: {
      quizId: req.params.id,
      total,
      correct,
      wrong: total - correct,
      xpAwarded: xp,
      recommendation: correct < total ? "Pelajari kembali materi terkait." : null,
    },
  });
});

export default router;
