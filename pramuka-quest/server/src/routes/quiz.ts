import { Router } from "express";
import { z } from "zod";
import { QUIZ } from "../data.js";
import { requireAuth, type AuthedRequest } from "../middleware/auth.js";
import { levelOf, saveStore, touchUser } from "../store.js";

const router = Router();

/* Soal dikirim tanpa kunci jawaban; penilaian dilakukan di server. */
router.get("/questions", (req, res) => {
  const category = String(req.query.category || "");
  const pool = category ? QUIZ.filter((q) => q.category === category) : QUIZ;
  const limit = Math.min(20, Math.max(1, Number(req.query.limit) || 10));
  const shuffled = [...pool].sort(() => Math.random() - 0.5).slice(0, limit);
  res.json({
    data: shuffled.map(({ id, category: cat, question, options }) => ({ id, category: cat, question, options })),
    total: shuffled.length,
  });
});

const submitSchema = z.object({
  answers: z
    .array(z.object({ id: z.string(), answer: z.number().int().min(0).max(10) }))
    .min(1, "Minimal satu jawaban")
    .max(50),
});

function grade(req: AuthedRequest, res: any, next: any) {
  try {
    const { answers } = submitSchema.parse(req.body);
    const seen = new Set<string>();
    const results = [];
    let correct = 0;
    for (const entry of answers) {
      if (seen.has(entry.id)) continue;
      seen.add(entry.id);
      const question = QUIZ.find((q) => q.id === entry.id);
      if (!question) continue;
      const isCorrect = entry.answer === question.answer;
      if (isCorrect) correct++;
      results.push({
        id: question.id,
        correct: isCorrect,
        correctAnswer: question.answer,
        explain: question.explain,
      });
    }
    if (!results.length) {
      return res.status(400).json({ error: "Tidak ada jawaban yang cocok dengan soal yang tersedia" });
    }
    const total = results.length;
    const xpAwarded = correct * 5 + (correct === total ? 20 : 0);
    req.user!.quiz.answered += total;
    req.user!.quiz.correct += correct;
    req.user!.quiz.sessions += 1;
    req.user!.xp += xpAwarded;
    touchUser(req.user!);
    saveStore();
    const level = levelOf(req.user!.xp);
    res.json({
      data: {
        total,
        correct,
        wrong: total - correct,
        scorePercent: Math.round((correct / total) * 100),
        xpAwarded,
        totalXp: req.user!.xp,
        level: level.level,
        levelName: level.name,
        results,
      },
    });
  } catch (err) {
    next(err);
  }
}

router.post("/submit", requireAuth, grade);
router.post("/:id/submit", requireAuth, grade);

export default router;
