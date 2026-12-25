export const XP_RULES = {
  READ_ARTICLE: 10,
  COMPLETE_QUIZ: 20,
  COMPLETE_SKU: 50,
  COMPLETE_SKK: 100,
  DAILY_QUEST: 25,
  WEEKLY_QUEST: 100,
  CHALLENGE: 50,
  DAILY_COMPLETION_BONUS: 50,
} as const;

export const LEVELS = [
  { level: 1, name: "Pemula", minXp: 0 },
  { level: 2, name: "Penjelajah", minXp: 200 },
  { level: 3, name: "Pengembara", minXp: 500 },
  { level: 4, name: "Petualang", minXp: 1000 },
  { level: 5, name: "Pramuka Terampil", minXp: 1800 },
  { level: 6, name: "Pramuka Tangguh", minXp: 3000 },
  { level: 7, name: "Pramuka Ahli", minXp: 5000 },
  { level: 8, name: "Pemimpin Muda", minXp: 7500 },
  { level: 9, name: "Sang Penjelajah", minXp: 11000 },
  { level: 10, name: "Master Kepramukaan", minXp: 16000 },
] as const;

export const ARTICLE_CATEGORIES = [
  "Sejarah Pramuka",
  "Teknik Kepramukaan",
  "Kepemimpinan",
  "Pioneering",
  "Morse",
  "Semaphore",
  "P3K",
  "Survival",
  "Navigasi",
  "Tali-temali",
  "Perkemahan",
  "Organisasi",
  "Dasa Darma",
  "Tri Satya",
  "Pengetahuan Umum",
  "Berita Pramuka",
] as const;

export const SKK_CATEGORIES = [
  "Agama",
  "Patriotisme",
  "Teknik Kepramukaan",
  "Pertanian",
  "Teknologi",
  "Kesehatan",
  "Seni",
  "Olahraga",
  "Lingkungan",
  "Komunikasi",
  "Keterampilan",
] as const;
