import { Router } from "express";
import { ARTICLES } from "../data.js";

const router = Router();

router.get("/", (req, res) => {
  const q = String(req.query.q || "").toLowerCase();
  const category = String(req.query.category || "");
  let items = ARTICLES;
  if (q) items = items.filter((a) => `${a.title} ${a.excerpt}`.toLowerCase().includes(q));
  if (category) items = items.filter((a) => a.category === category);
  res.json({ data: items, total: items.length });
});

router.get("/:slug", (req, res) => {
  const article = ARTICLES.find((a) => a.slug === req.params.slug);
  if (!article) return res.status(404).json({ error: "Artikel tidak ditemukan" });
  res.json({ data: article });
});

export default router;
