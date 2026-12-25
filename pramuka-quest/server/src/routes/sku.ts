import { Router } from "express";
import { SKU } from "../data.js";

const router = Router();

router.get("/", (req, res) => {
  const golongan = String(req.query.golongan || "");
  const q = String(req.query.q || "").toLowerCase();
  let items = SKU;
  if (golongan) items = items.filter((s) => s.golongan === golongan);
  if (q) items = items.filter((s) => s.title.toLowerCase().includes(q));
  res.json({ data: items, total: items.length });
});

router.get("/:id", (req, res) => {
  const item = SKU.find((s) => s.id === req.params.id);
  if (!item) return res.status(404).json({ error: "SKU tidak ditemukan" });
  res.json({ data: item });
});

export default router;
