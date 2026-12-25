import { Router } from "express";

const router = Router();

const SAKU_ITEMS = [
  { id: "s1", category: "Kode Kehormatan", title: "Tri Satya", content: "Demi kehormatanku aku berjanji akan bersungguh-sungguh..." },
  { id: "s2", category: "Kode Kehormatan", title: "Dasa Darma", content: "1. Takwa kepada Tuhan YME, 2. Cinta alam dan kasih sayang sesama manusia..." },
  { id: "s3", category: "Sandi", title: "Tabel Morse", content: "A .-  B -...  C -.-.  D -..  E ." },
  { id: "s4", category: "Sandi", title: "Tabel Semaphore", content: "A: 1-2  B: 1-3  C: 1-4 ..." },
  { id: "s5", category: "Teknik", title: "Simpul Hidup", content: "Simpul yang mudah dilepas..." },
  { id: "s6", category: "Teknik", title: "Simpul Mati", content: "Simpul yang tidak mudah lepas..." },
  { id: "s7", category: "Survival", title: "Membuat Bivak", content: "Bivak dibuat dari ponco, tali, dan dahan..." },
  { id: "s8", category: "P3K", title: "Penanganan Luka Ringan", content: "Bersihkan luka dengan air bersih..." },
  { id: "s9", category: "Perlengkapan", title: "Checklist Kemah", content: "Tenda, sleeping bag, matras, senter, P3K..." },
  { id: "s10", category: "Navigasi", title: "Bagian Kompas", content: "Dial, jarum, sighting line, dan bezel..." },
];

router.get("/", (req, res) => {
  const q = String(req.query.q || "").toLowerCase();
  const items = q
    ? SAKU_ITEMS.filter(
        (s) =>
          s.title.toLowerCase().includes(q) ||
          s.content.toLowerCase().includes(q)
      )
    : SAKU_ITEMS;
  res.json({ data: items });
});

router.get("/:id", (req, res) => {
  const item = SAKU_ITEMS.find((s) => s.id === req.params.id);
  if (!item) return res.status(404).json({ error: "Item saku tidak ditemukan" });
  res.json({ data: item });
});

export default router;
