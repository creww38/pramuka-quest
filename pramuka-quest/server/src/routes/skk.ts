import { Router } from "express";

const router = Router();

const SKK_LIST = Array.from({ length: 10 }).map((_, i) => ({
  id: `skk-${i + 1}`,
  category: ["Kesehatan", "Teknologi", "Seni", "Olahraga", "Lingkungan"][i % 5],
  name: [
    "Pertolongan Pertama",
    "Pengoperasian Komputer",
    "Menyanyi",
    "Renang",
    "Berkebun",
    "Fotografi",
    "Bela Diri",
    "Menjahit",
    "Pramuka Siaga",
    "Navigasi Darat",
  ][i],
  description: `SKK bidang ${i + 1}`,
  level: (["purwa", "madya", "utama"] as const)[i % 3],
  xpReward: 100,
}));

router.get("/", (_req, res) => {
  res.json({ data: SKK_LIST });
});

router.get("/:id", (req, res) => {
  const item = SKK_LIST.find((s) => s.id === req.params.id);
  if (!item) return res.status(404).json({ error: "SKK tidak ditemukan" });
  res.json({ data: item });
});

export default router;
