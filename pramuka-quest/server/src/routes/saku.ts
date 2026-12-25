import { Router } from "express";
import { SAKU } from "../data.js";

const router = Router();

router.get("/", (req, res) => {
  const category = String(req.query.category || "");
  const q = String(req.query.q || "").toLowerCase();
  let items = SAKU;
  if (category) items = items.filter((s) => s.category === category);
  if (q) items = items.filter((s) => `${s.title} ${s.category}`.toLowerCase().includes(q));
  res.json({ data: items, total: items.length });
});

router.get("/:id", (req, res) => {
  const item = SAKU.find((s) => s.id === req.params.id);
  if (!item) return res.status(404).json({ error: "Item saku tidak ditemukan" });
  res.json({ data: item });
});

export default router;
