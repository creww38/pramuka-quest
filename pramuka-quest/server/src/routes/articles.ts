import { Router } from "express";

const router = Router();

const ARTICLES = [
  {
    id: "a1",
    slug: "sejarah-pramuka-dunia",
    title: "Sejarah Pramuka Dunia",
    excerpt: "Perjalanan Gerakan Pramuka dari Baden-Powell hingga Indonesia.",
    content: "Gerakan Pramuka didirikan oleh Lord Robert Baden-Powell pada tahun 1907...",
    authorName: "Kak Admin",
    categoryId: "sejarah",
    tags: ["sejarah", "dunia"],
    readTimeMinutes: 6,
    publishedAt: new Date().toISOString(),
    viewCount: 120,
  },
  {
    id: "a2",
    slug: "cara-membaca-morse",
    title: "Cara Membaca Sandi Morse",
    excerpt: "Panduan lengkap morse untuk Penggalang dan Penegak.",
    content: "Sandi morse adalah representasi huruf menggunakan titik dan garis...",
    authorName: "Kak Admin",
    categoryId: "morse",
    tags: ["morse", "sandi"],
    readTimeMinutes: 5,
    publishedAt: new Date().toISOString(),
    viewCount: 98,
  },
];

router.get("/", (req, res) => {
  const q = String(req.query.q || "").toLowerCase();
  const category = String(req.query.category || "");
  let items = ARTICLES;
  if (q) {
    items = items.filter(
      (a) =>
        a.title.toLowerCase().includes(q) ||
        a.excerpt.toLowerCase().includes(q)
    );
  }
  if (category) {
    items = items.filter((a) => a.categoryId === category);
  }
  res.json({ data: items, total: items.length });
});

router.get("/:slug", (req, res) => {
  const article = ARTICLES.find((a) => a.slug === req.params.slug);
  if (!article) return res.status(404).json({ error: "Artikel tidak ditemukan" });
  res.json({ data: article });
});

export default router;
