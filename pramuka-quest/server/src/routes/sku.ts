import { Router } from "express";

const router = Router();

const SKU_LIST = Array.from({ length: 10 }).map((_, i) => ({
  id: `sku-${i + 1}`,
  golongan: i < 3 ? "siaga" : i < 6 ? "penggalang" : i < 9 ? "penegak" : "pandega",
  number: i + 1,
  title: [
    "Memahami Tri Satya",
    "Memahami Dasa Darma",
    "Simpul Dasar",
    "Sandi Morse",
    "Sandi Semaphore",
    "Pertolongan Pertama",
    "Navigasi Kompas",
    "Pioneering",
    "Survival Dasar",
    "Kepemimpinan Regu",
  ][i],
  description: `Materi SKU #${i + 1}`,
  xpReward: 50,
}));

router.get("/", (_req, res) => {
  res.json({ data: SKU_LIST });
});

router.get("/:id", (req, res) => {
  const item = SKU_LIST.find((s) => s.id === req.params.id);
  if (!item) return res.status(404).json({ error: "SKU tidak ditemukan" });
  res.json({ data: item });
});

export default router;
