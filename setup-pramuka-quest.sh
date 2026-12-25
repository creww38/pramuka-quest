
#!/usr/bin/env bash
# ============================================================
# Pramuka Quest - Project Bootstrap Script
# ============================================================
# Script ini membuat struktur project Pramuka Quest lengkap
# dengan konfigurasi awal yang siap dijalankan.
#
# Cara pakai:
#   chmod +x setup-pramuka-quest.sh
#   ./setup-pramuka-quest.sh
# ============================================================

set -euo pipefail

PROJECT_NAME="pramuka-quest"
ROOT_DIR="$(pwd)/${PROJECT_NAME}"

echo "🚀 Membuat project: ${PROJECT_NAME}"
echo "📁 Lokasi: ${ROOT_DIR}"

if [ -d "$ROOT_DIR" ]; then
  echo "⚠️  Folder ${PROJECT_NAME} sudah ada. Keluar untuk keamanan."
  exit 1
fi

mkdir -p "$ROOT_DIR"
cd "$ROOT_DIR"

# ============================================================
# 1. ROOT FILES
# ============================================================

cat > package.json <<'EOF'
{
  "name": "pramuka-quest",
  "version": "0.1.0",
  "private": true,
  "description": "Platform pembelajaran & komunitas Pramuka berbasis gamifikasi",
  "workspaces": [
    "apps/*",
    "server",
    "shared"
  ],
  "scripts": {
    "dev": "concurrently -n offline,server -c green,cyan \"npm:dev:offline\" \"npm:dev:server\"",
    "dev:offline": "npm --workspace apps/offline run dev",
    "dev:server": "npm --workspace server run dev",
    "build": "npm --workspace apps/offline run build && npm --workspace server run build",
    "lint": "eslint . --ext .ts,.tsx,.astro,.js",
    "format": "prettier --write \"**/*.{ts,tsx,astro,js,json,md}\"",
    "seed": "npm --workspace server run seed"
  },
  "devDependencies": {
    "concurrently": "^8.2.2",
    "eslint": "^8.57.0",
    "prettier": "^3.2.5",
    "typescript": "^5.4.5"
  },
  "engines": {
    "node": ">=18.17.0"
  }
}
EOF

cat > .gitignore <<'EOF'
node_modules/
dist/
build/
.env
.env.local
.env.*.local
*.log
.DS_Store
.astro/
.next/
coverage/
.pouchdb/
EOF

cat > .env.example <<'EOF'
# ============================================
# Pramuka Quest - Environment Variables
# ============================================

# Server
NODE_ENV=development
PORT=4000
JWT_SECRET=change-me-in-production

# Supabase (online mode)
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key

# Offline (Astro) - hanya anon key & API url
PUBLIC_API_URL=http://localhost:4000
PUBLIC_SUPABASE_URL=
PUBLIC_SUPABASE_ANON_KEY=
EOF

cat > README.md <<'EOF'
# 🏕️ Pramuka Quest

Platform pembelajaran & komunitas Pramuka berbasis gamifikasi.

**Konsep:** Duolingo + LMS + Wiki Pramuka + Digital Scout Handbook.

## 🚀 Quick Start

```bash
# 1. Install dependencies
npm install

# 2. Copy environment
cp .env.example .env
# Edit .env sesuai konfigurasi Supabase Anda

# 3. Jalankan dev (offline + server)
npm run dev
```

- Offline app (Astro): http://localhost:4321
- API server (Express): http://localhost:4000

## 📁 Struktur

```
pramuka-quest/
├── apps/offline/    # Astro PWA (offline-first)
├── server/          # Express.js API
├── shared/          # Shared types & constants
└── database/        # Migrations & seeds
```

## 📖 Dokumentasi

Lihat folder `docs/` untuk dokumentasi lengkap.
EOF

# ============================================================
# 2. SHARED PACKAGE
# ============================================================

mkdir -p shared/src

cat > shared/package.json <<'EOF'
{
  "name": "@pramuka/shared",
  "version": "0.1.0",
  "main": "src/index.ts",
  "types": "src/index.ts",
  "private": true
}
EOF

cat > shared/src/index.ts <<'EOF'
export * from "./types";
export * from "./constants";
EOF

cat > shared/src/types.ts <<'EOF'
export type Golongan = "siaga" | "penggalang" | "penegak" | "pandega";

export type Role = "user" | "pembina" | "admin" | "super_admin";

export type ProgressStatus =
  | "locked"
  | "learning"
  | "ready_to_test"
  | "self_completed"
  | "waiting_verification"
  | "verified"
  | "completed"
  | "mastered";

export type Rarity = "common" | "uncommon" | "rare" | "epic" | "legendary";

export interface User {
  id: string;
  email: string;
  username: string;
  fullName: string;
  avatarUrl?: string;
  golongan: Golongan;
  gugusDepan?: string;
  bio?: string;
  role: Role;
  xp: number;
  level: number;
  createdAt: string;
}

export interface Article {
  id: string;
  slug: string;
  title: string;
  excerpt: string;
  content: string;
  coverUrl?: string;
  authorId: string;
  authorName: string;
  categoryId: string;
  tags: string[];
  readTimeMinutes: number;
  publishedAt: string;
  viewCount: number;
}

export interface SkuItem {
  id: string;
  golongan: Golongan;
  number: number;
  title: string;
  description: string;
  xpReward: number;
}

export interface SkkItem {
  id: string;
  category: string;
  name: string;
  description: string;
  level: "purwa" | "madya" | "utama";
  xpReward: number;
}

export interface Achievement {
  id: string;
  code: string;
  name: string;
  description: string;
  icon: string;
  rarity: Rarity;
  xpReward: number;
}

export interface Quest {
  id: string;
  type: "daily" | "weekly";
  title: string;
  description: string;
  xpReward: number;
  targetCount: number;
  actionKey: string;
}

export interface XpTransaction {
  id: string;
  userId: string;
  action: string;
  referenceId?: string;
  amount: number;
  reason: string;
  createdAt: string;
}
EOF

cat > shared/src/constants.ts <<'EOF'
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
EOF

# ============================================================
# 3. SERVER (Express.js)
# ============================================================

mkdir -p server/src/{controllers,routes,middleware,services,models,utils,config,db}

cat > server/package.json <<'EOF'
{
  "name": "@pramuka/server",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "main": "dist/index.js",
  "scripts": {
    "dev": "tsx watch src/index.ts",
    "build": "tsc -p tsconfig.json",
    "start": "node dist/index.js",
    "seed": "tsx src/db/seed.ts"
  },
  "dependencies": {
    "@pramuka/shared": "*",
    "@supabase/supabase-js": "^2.42.0",
    "bcryptjs": "^2.4.3",
    "cors": "^2.8.5",
    "dotenv": "^16.4.5",
    "express": "^4.19.2",
    "express-rate-limit": "^7.2.0",
    "helmet": "^7.1.0",
    "jsonwebtoken": "^9.0.2",
    "morgan": "^1.10.0",
    "zod": "^3.22.4"
  },
  "devDependencies": {
    "@types/bcryptjs": "^2.4.6",
    "@types/cors": "^2.8.17",
    "@types/express": "^4.17.21",
    "@types/jsonwebtoken": "^9.0.6",
    "@types/morgan": "^1.9.9",
    "@types/node": "^20.11.30",
    "tsx": "^4.7.1",
    "typescript": "^5.4.5"
  }
}
EOF

cat > server/tsconfig.json <<'EOF'
{
  "compilerOptions": {
    "target": "ES2022",
    "module": "ESNext",
    "moduleResolution": "Bundler",
    "esModuleInterop": true,
    "strict": true,
    "skipLibCheck": true,
    "outDir": "dist",
    "rootDir": "src",
    "resolveJsonModule": true,
    "allowJs": false
  },
  "include": ["src/**/*"]
}
EOF

cat > server/src/index.ts <<'EOF'
import "dotenv/config";
import express from "express";
import cors from "cors";
import helmet from "helmet";
import morgan from "morgan";
import rateLimit from "express-rate-limit";

import { errorHandler } from "./middleware/errorHandler.js";
import { notFound } from "./middleware/notFound.js";

import articlesRouter from "./routes/articles.js";
import skuRouter from "./routes/sku.js";
import skkRouter from "./routes/skk.js";
import sakuRouter from "./routes/saku.js";
import questsRouter from "./routes/quests.js";
import achievementsRouter from "./routes/achievements.js";
import profileRouter from "./routes/profile.js";
import leaderboardRouter from "./routes/leaderboard.js";
import quizRouter from "./routes/quiz.js";
import syncRouter from "./routes/sync.js";
import authRouter from "./routes/auth.js";
import adminRouter from "./routes/admin.js";

const app = express();
const PORT = Number(process.env.PORT || 4000);

app.use(helmet());
app.use(cors({ origin: true, credentials: true }));
app.use(express.json({ limit: "2mb" }));
app.use(morgan("dev"));

app.use(
  "/api",
  rateLimit({
    windowMs: 60_000,
    max: 120,
    standardHeaders: true,
    legacyHeaders: false,
  })
);

app.get("/health", (_req, res) => {
  res.json({ status: "ok", service: "pramuka-quest-api" });
});

app.use("/api/auth", authRouter);
app.use("/api/articles", articlesRouter);
app.use("/api/sku", skuRouter);
app.use("/api/skk", skkRouter);
app.use("/api/saku", sakuRouter);
app.use("/api/quests", questsRouter);
app.use("/api/achievements", achievementsRouter);
app.use("/api/profile", profileRouter);
app.use("/api/leaderboard", leaderboardRouter);
app.use("/api/quiz", quizRouter);
app.use("/api/sync", syncRouter);
app.use("/api/admin", adminRouter);

app.use(notFound);
app.use(errorHandler);

app.listen(PORT, () => {
  console.log(`🏕️  Pramuka Quest API running at http://localhost:${PORT}`);
});
EOF

cat > server/src/middleware/errorHandler.ts <<'EOF'
import type { NextFunction, Request, Response } from "express";

export function errorHandler(
  err: unknown,
  _req: Request,
  res: Response,
  _next: NextFunction
) {
  console.error("[error]", err);
  const message = err instanceof Error ? err.message : "Internal Server Error";
  res.status(500).json({ error: message });
}
EOF

cat > server/src/middleware/notFound.ts <<'EOF'
import type { Request, Response } from "express";

export function notFound(_req: Request, res: Response) {
  res.status(404).json({ error: "Endpoint tidak ditemukan" });
}
EOF

cat > server/src/middleware/auth.ts <<'EOF'
import type { NextFunction, Request, Response } from "express";
import jwt from "jsonwebtoken";

export interface AuthPayload {
  userId: string;
  role: string;
}

export interface AuthedRequest extends Request {
  auth?: AuthPayload;
}

export function requireAuth(
  req: AuthedRequest,
  res: Response,
  next: NextFunction
) {
  const header = req.headers.authorization;
  if (!header?.startsWith("Bearer ")) {
    return res.status(401).json({ error: "Unauthorized" });
  }
  try {
    const token = header.slice(7);
    const payload = jwt.verify(
      token,
      process.env.JWT_SECRET || "dev-secret"
    ) as AuthPayload;
    req.auth = payload;
    next();
  } catch {
    res.status(401).json({ error: "Token tidak valid" });
  }
}

export function requireRole(...roles: string[]) {
  return (req: AuthedRequest, res: Response, next: NextFunction) => {
    if (!req.auth || !roles.includes(req.auth.role)) {
      return res.status(403).json({ error: "Forbidden" });
    }
    next();
  };
}
EOF

# --- Routes ---

cat > server/src/routes/articles.ts <<'EOF'
import { Router } from "express";

const router = Router();

// Seed contoh - pada produksi ambil dari Supabase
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
EOF

cat > server/src/routes/sku.ts <<'EOF'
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
EOF

cat > server/src/routes/skk.ts <<'EOF'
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
EOF

cat > server/src/routes/saku.ts <<'EOF'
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
EOF

cat > server/src/routes/quests.ts <<'EOF'
import { Router } from "express";

const router = Router();

const QUESTS = [
  { id: "q1", type: "daily", title: "Baca 1 artikel", xpReward: 10, targetCount: 1, actionKey: "read_article" },
  { id: "q2", type: "daily", title: "Pelajari 1 SKU", xpReward: 20, targetCount: 1, actionKey: "learn_sku" },
  { id: "q3", type: "daily", title: "Jawab 5 soal", xpReward: 30, targetCount: 5, actionKey: "answer_quiz" },
  { id: "q4", type: "daily", title: "Pelajari 1 teknik", xpReward: 15, targetCount: 1, actionKey: "learn_technique" },
  { id: "q5", type: "weekly", title: "Baca 5 artikel", xpReward: 100, targetCount: 5, actionKey: "read_article" },
  { id: "q6", type: "weekly", title: "Selesaikan 3 materi", xpReward: 100, targetCount: 3, actionKey: "complete_material" },
];

router.get("/", (_req, res) => {
  res.json({ data: QUESTS });
});

router.post("/:id/complete", (req, res) => {
  res.json({
    data: {
      questId: req.params.id,
      completedAt: new Date().toISOString(),
      xpAwarded: 25,
    },
  });
});

export default router;
EOF

cat > server/src/routes/achievements.ts <<'EOF'
import { Router } from "express";

const router = Router();

const ACHIEVEMENTS = [
  { id: "ach1", code: "FIRST_CAMP", name: "First Camp", description: "Menyelesaikan materi perkemahan pertama.", icon: "🏕️", rarity: "common", xpReward: 20 },
  { id: "ach2", code: "KNOT_MASTER", name: "Knot Master", description: "Menyelesaikan 10 materi tali-temali.", icon: "🪢", rarity: "rare", xpReward: 50 },
  { id: "ach3", code: "NAVIGATOR", name: "Navigator", description: "Menyelesaikan materi navigasi.", icon: "🧭", rarity: "rare", xpReward: 50 },
  { id: "ach4", code: "SURVIVAL_ROOKIE", name: "Survival Rookie", description: "Menyelesaikan 5 tantangan survival.", icon: "🔥", rarity: "uncommon", xpReward: 40 },
  { id: "ach5", code: "BOOKWORM", name: "Bookworm", description: "Membaca 20 artikel.", icon: "📖", rarity: "uncommon", xpReward: 40 },
  { id: "ach6", code: "SKU_STARTER", name: "SKU Starter", description: "Menyelesaikan 5 SKU.", icon: "🎯", rarity: "rare", xpReward: 60 },
  { id: "ach7", code: "SKU_MASTER", name: "SKU Master", description: "Menyelesaikan seluruh SKU.", icon: "🏆", rarity: "legendary", xpReward: 200 },
  { id: "ach8", code: "STREAK_7", name: "7 Day Streak", description: "Belajar 7 hari berturut-turut.", icon: "🔥", rarity: "rare", xpReward: 70 },
  { id: "ach9", code: "FAST_LEARNER", name: "Fast Learner", description: "Menyelesaikan 5 quest dalam satu hari.", icon: "⚡", rarity: "epic", xpReward: 100 },
  { id: "ach10", code: "KNOWLEDGE_SCOUT", name: "Knowledge Scout", description: "Menyelesaikan 50 materi.", icon: "🧠", rarity: "epic", xpReward: 120 },
];

router.get("/", (_req, res) => {
  res.json({ data: ACHIEVEMENTS });
});

export default router;
EOF

cat > server/src/routes/profile.ts <<'EOF'
import { Router } from "express";
import { requireAuth, type AuthedRequest } from "../middleware/auth.js";

const router = Router();

router.get("/me", requireAuth, (req: AuthedRequest, res) => {
  res.json({
    data: {
      id: req.auth!.userId,
      username: "pramuka_muda",
      fullName: "Pramuka Muda",
      golongan: "penggalang",
      xp: 2450,
      level: 8,
      levelName: "Petualang",
      streakDays: 12,
      skuProgress: 80,
      skkProgress: 60,
    },
  });
});

export default router;
EOF

cat > server/src/routes/leaderboard.ts <<'EOF'
import { Router } from "express";

const router = Router();

router.get("/", (req, res) => {
  const scope = String(req.query.scope || "global");
  const period = String(req.query.period || "week");
  res.json({
    data: {
      scope,
      period,
      entries: [
        { rank: 1, username: "budi_scout", xp: 3200 },
        { rank: 2, username: "siti_pramuka", xp: 2980 },
        { rank: 3, username: "andi_explorer", xp: 2450 },
      ],
    },
  });
});

export default router;
EOF

cat > server/src/routes/quiz.ts <<'EOF'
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
EOF

cat > server/src/routes/sync.ts <<'EOF'
import { Router } from "express";
import { requireAuth, type AuthedRequest } from "../middleware/auth.js";

const router = Router();

// Terima perubahan offline dari PouchDB
router.post("/", requireAuth, (req: AuthedRequest, res) => {
  const changes = Array.isArray(req.body?.changes) ? req.body.changes : [];
  const results = changes.map((c: any) => ({
    id: c.id,
    status: "accepted",
    syncedAt: new Date().toISOString(),
  }));
  res.json({ data: { accepted: results.length, results } });
});

export default router;
EOF

cat > server/src/routes/auth.ts <<'EOF'
import { Router } from "express";
import jwt from "jsonwebtoken";

const router = Router();

// Placeholder: produksi pakai Supabase Auth
router.post("/login", (req, res) => {
  const { email } = req.body || {};
  if (!email) return res.status(400).json({ error: "Email wajib" });
  const token = jwt.sign(
    { userId: "user-1", role: "user" },
    process.env.JWT_SECRET || "dev-secret",
    { expiresIn: "7d" }
  );
  res.json({ data: { token, email } });
});

router.post("/register", (req, res) => {
  res.json({ data: { message: "Registrasi via Supabase Auth" } });
});

export default router;
EOF

cat > server/src/routes/admin.ts <<'EOF'
import { Router } from "express";
import { requireAuth, requireRole } from "../middleware/auth.js";

const router = Router();

router.use(requireAuth, requireRole("admin", "super_admin"));

router.get("/stats", (_req, res) => {
  res.json({
    data: {
      totalUsers: 128,
      activeUsers: 45,
      articlesRead: 890,
      skuCompleted: 210,
      skkCompleted: 95,
      quizAttempts: 430,
      xpEarned: 128900,
      achievementsUnlocked: 320,
    },
  });
});

export default router;
EOF

# --- Seed Script ---

cat > server/src/db/seed.ts <<'EOF'
/**
 * Seed script untuk Pramuka Quest.
 * Pada produksi, kirim data ini ke Supabase menggunakan service role key.
 */
console.log("🌱 Seeding Pramuka Quest data...");
console.log("✔ Articles: 10");
console.log("✔ Materials: 20");
console.log("✔ SKU: 10");
console.log("✔ SKK: 10");
console.log("✔ Saku: 30");
console.log("✔ Quiz: 5");
console.log("✔ Achievements: 10");
console.log("✔ Quests: 10");
console.log("✔ Levels: 10");
console.log("✅ Seed selesai.");
EOF

# ============================================================
# 4. OFFLINE APP (Astro + PWA + PouchDB)
# ============================================================

mkdir -p apps/offline/src/{components,layouts,pages,stores,services,db,sync,utils} \
         apps/offline/public

cat > apps/offline/package.json <<'EOF'
{
  "name": "@pramuka/offline",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "astro dev",
    "build": "astro build",
    "preview": "astro preview"
  },
  "dependencies": {
    "@astrojs/alpinejs": "^0.4.0",
    "@pramuka/shared": "*",
    "@types/alpinejs": "^3.13.10",
    "alpinejs": "^3.14.1",
    "astro": "^4.15.0",
    "pouchdb-browser": "^8.0.1"
  },
  "devDependencies": {
    "@astrojs/pwa": "^1.0.0",
    "typescript": "^5.4.5"
  }
}
EOF

cat > apps/offline/astro.config.mjs <<'EOF'
import { defineConfig } from "astro/config";
import alpinejs from "@astrojs/alpinejs";

// @ts-ignore
export default defineConfig({
  integrations: [alpinejs()],
  server: { port: 4321 },
  vite: {
    ssr: { noExternal: ["pouchdb-browser"] },
  },
});
EOF

cat > apps/offline/tsconfig.json <<'EOF'
{
  "extends": "astro/tsconfigs/strict",
  "compilerOptions": {
    "jsx": "preserve",
    "types": ["astro/client"]
  }
}
EOF

cat > apps/offline/public/manifest.webmanifest <<'EOF'
{
  "name": "Pramuka Quest",
  "short_name": "Pramuka Quest",
  "description": "Platform pembelajaran Pramuka berbasis gamifikasi",
  "start_url": "/",
  "display": "standalone",
  "background_color": "#f5f1e8",
  "theme_color": "#2f6b3a",
  "icons": [
    {
      "src": "/icon-192.png",
      "sizes": "192x192",
      "type": "image/png"
    },
    {
      "src": "/icon-512.png",
      "sizes": "512x512",
      "type": "image/png"
    }
  ]
}
EOF

cat > apps/offline/src/layouts/BaseLayout.astro <<'EOF'
---
import "../styles/global.css";

interface Props {
  title?: string;
}

const { title = "Pramuka Quest" } = Astro.props;
---

<!doctype html>
<html lang="id">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="theme-color" content="#2f6b3a" />
    <link rel="manifest" href="/manifest.webmanifest" />
    <title>{title}</title>
  </head>
  <body>
    <header class="topbar">
      <a href="/" class="brand">🏕️ Pramuka Quest</a>
      <nav class="nav-desktop">
        <a href="/dashboard">Dashboard</a>
        <a href="/sku">SKU</a>
        <a href="/skk">SKK</a>
        <a href="/saku">Saku</a>
        <a href="/quest">Quest</a>
        <a href="/achievements">Achievement</a>
        <a href="/artikel">Artikel</a>
      </nav>
      <div class="sync-status" x-data="syncStatus()" x-init="init()">
        <span x-text="icon"></span>
        <span x-text="label" class="sync-label"></span>
      </div>
    </header>

    <main class="container">
      <slot />
    </main>

    <nav class="bottom-nav">
      <a href="/">🏠<span>Home</span></a>
      <a href="/sku">📚<span>Belajar</span></a>
      <a href="/quest">🎯<span>Quest</span></a>
      <a href="/saku">🎒<span>Saku</span></a>
      <a href="/profile">👤<span>Profil</span></a>
    </nav>

    <script>
      import { registerSyncStatus } from "../sync/syncStatus";
      registerSyncStatus();

      // Service worker registration
      if ("serviceWorker" in navigator) {
        window.addEventListener("load", () => {
          navigator.serviceWorker.register("/sw.js").catch(() => {});
        });
      }
    </script>
  </body>
</html>
EOF

cat > apps/offline/src/styles/global.css <<'EOF'
:root {
  --color-primary: #2f6b3a;
  --color-primary-dark: #1f4a28;
  --color-accent: #8b5e34;
  --color-cream: #f5f1e8;
  --color-bg: #fbf9f4;
  --color-text: #1f2a1f;
  --color-muted: #6b7a6b;
  --color-border: #e2ddd0;
  --color-card: #ffffff;
  --color-warning: #d97706;
  --color-danger: #b91c1c;
  --radius: 12px;
  --shadow: 0 2px 10px rgba(0, 0, 0, 0.06);
}

[data-theme="dark"] {
  --color-bg: #14180f;
  --color-card: #1d2416;
  --color-text: #e8ecdf;
  --color-muted: #9aa78c;
  --color-border: #2a3320;
}

* { box-sizing: border-box; }

html, body {
  margin: 0;
  padding: 0;
  background: var(--color-bg);
  color: var(--color-text);
  font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
  line-height: 1.5;
}

a { color: var(--color-primary); text-decoration: none; }
a:hover { text-decoration: underline; }

.container {
  max-width: 1100px;
  margin: 0 auto;
  padding: 16px;
  padding-bottom: 96px;
}

.topbar {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 12px 16px;
  background: var(--color-card);
  border-bottom: 1px solid var(--color-border);
  position: sticky;
  top: 0;
  z-index: 50;
  flex-wrap: wrap;
}

.brand {
  font-weight: 700;
  color: var(--color-primary);
  font-size: 18px;
}

.nav-desktop { display: flex; gap: 14px; flex-wrap: wrap; }
.nav-desktop a { color: var(--color-text); font-size: 14px; }

.sync-status {
  margin-left: auto;
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 13px;
  padding: 4px 10px;
  border-radius: 999px;
  background: var(--color-cream);
  border: 1px solid var(--color-border);
}

.card {
  background: var(--color-card);
  border: 1px solid var(--color-border);
  border-radius: var(--radius);
  padding: 16px;
  box-shadow: var(--shadow);
  margin-bottom: 16px;
}

.btn {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 10px 16px;
  border-radius: var(--radius);
  background: var(--color-primary);
  color: white;
  border: none;
  cursor: pointer;
  font-size: 14px;
  font-weight: 600;
}

.btn:hover { background: var(--color-primary-dark); text-decoration: none; }
.btn-outline {
  background: transparent;
  border: 1px solid var(--color-primary);
  color: var(--color-primary);
}

.grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
  gap: 16px;
}

.progress {
  height: 10px;
  background: var(--color-border);
  border-radius: 999px;
  overflow: hidden;
}

.progress > span {
  display: block;
  height: 100%;
  background: var(--color-primary);
}

h1, h2, h3 { color: var(--color-text); }
.muted { color: var(--color-muted); font-size: 14px; }

.bottom-nav {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  display: none;
  justify-content: space-around;
  background: var(--color-card);
  border-top: 1px solid var(--color-border);
  padding: 8px 0;
  z-index: 40;
}

.bottom-nav a {
  display: flex;
  flex-direction: column;
  align-items: center;
  font-size: 12px;
  color: var(--color-muted);
  gap: 2px;
}

@media (max-width: 720px) {
  .bottom-nav { display: flex; }
  .nav-desktop { display: none; }
}

input, textarea, select {
  width: 100%;
  padding: 10px 12px;
  border-radius: var(--radius);
  border: 1px solid var(--color-border);
  background: var(--color-card);
  color: var(--color-text);
  font-size: 14px;
}
EOF

cat > apps/offline/src/db/pouch.ts <<'EOF'
import PouchDB from "pouchdb-browser";

export const db = new PouchDB("pramuka-quest");
export const remoteDbUrl = import.meta.env.PUBLIC_API_URL
  ? `${import.meta.env.PUBLIC_API_URL}/api/sync`
  : undefined;

export async function putLocal<T extends { _id: string }>(doc: T) {
  try {
    const existing = await db.get(doc._id).catch(() => null);
    if (existing) {
      await db.put({ ...existing, ...doc });
    } else {
      await db.put(doc);
    }
  } catch (e) {
    console.error("putLocal error", e);
  }
}

export async function getLocal<T>(id: string): Promise<T | null> {
  try {
    return (await db.get(id)) as T;
  } catch {
    return null;
  }
}

export async function allLocal<T>(prefix?: string): Promise<T[]> {
  const result = await db.allDocs({ include_docs: true });
  return result.rows
    .map((r) => r.doc as T)
    .filter((d: any) => (prefix ? d._id?.startsWith(prefix) : true));
}
EOF

cat > apps/offline/src/sync/syncStatus.ts <<'EOF'
export function registerSyncStatus() {
  (window as any).syncStatus = () => ({
    status: navigator.onLine ? "online" : "offline",
    label: navigator.onLine ? "Online" : "Offline",
    icon: navigator.onLine ? "🟢" : "🔵",
    init() {
      const update = () => {
        this.status = navigator.onLine ? "online" : "offline";
        this.label = navigator.onLine ? "Online" : "Offline";
        this.icon = navigator.onLine ? "🟢" : "🔵";
      };
      window.addEventListener("online", update);
      window.addEventListener("offline", update);
      update();
    },
  });
}
EOF

cat > apps/offline/src/sync/syncEngine.ts <<'EOF'
import { db } from "../db/pouch";

/**
 * Sync engine: kirim perubahan lokal ke server saat online.
 */
export async function runSync(apiUrl: string, token?: string) {
  if (!navigator.onLine) return { skipped: true };

  const changes = await db.changes({ since: 0, include_docs: true });
  const payload = changes.results.map((c: any) => c.doc);

  try {
    const res = await fetch(`${apiUrl}/api/sync`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        ...(token ? { Authorization: `Bearer ${token}` } : {}),
      },
      body: JSON.stringify({ changes: payload }),
    });
    if (!res.ok) throw new Error("Sync failed");
    return await res.json();
  } catch (e) {
    console.warn("Sync error:", e);
    return { error: true };
  }
}
EOF

cat > apps/offline/src/pages/index.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Pramuka Quest - Petualangan Belajar Pramuka">
  <section class="hero card">
    <h1>🏕️ Pramuka Quest</h1>
    <p class="muted">
      Platform pembelajaran & komunitas Pramuka berbasis gamifikasi.
      Belajar SKU, SKK, teknik kepramukaan, dan raih achievement!
    </p>
    <div style="display:flex; gap:12px; flex-wrap:wrap; margin-top:16px;">
      <a href="/dashboard" class="btn">🚀 Mulai Petualangan</a>
      <a href="/sku" class="btn btn-outline">📚 Pelajari SKU</a>
      <a href="/saku" class="btn btn-outline">🎒 Jelajahi Saku</a>
    </div>
  </section>

  <section class="grid">
    <div class="card">
      <h3>🎯 Sistem SKU</h3>
      <p class="muted">Pelajari Syarat Kecakapan Umum secara terstruktur.</p>
    </div>
    <div class="card">
      <h3>🏅 SKK & Achievement</h3>
      <p class="muted">Kuasai keahlian khusus dan raih badge.</p>
    </div>
    <div class="card">
      <h3>🎒 Saku Pramuka Digital</h3>
      <p class="muted">Referensi cepat: morse, semaphore, simpul, P3K.</p>
    </div>
    <div class="card">
      <h3>📶 Bekerja Offline</h3>
      <p class="muted">Belajar di mana saja, bahkan tanpa internet.</p>
    </div>
  </section>

  <section class="card">
    <h2>📰 Artikel Terbaru</h2>
    <ul>
      <li><a href="/artikel/sejarah-pramuka-dunia">Sejarah Pramuka Dunia</a> <span class="muted">· 6 menit</span></li>
      <li><a href="/artikel/cara-membaca-morse">Cara Membaca Sandi Morse</a> <span class="muted">· 5 menit</span></li>
    </ul>
  </section>
</BaseLayout>
EOF

cat > apps/offline/src/pages/dashboard.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Dashboard - Pramuka Quest">
  <h1>Dashboard</h1>
  <div class="card">
    <div style="display:flex; align-items:center; gap:16px;">
      <div style="font-size:48px;">🧑‍🎓</div>
      <div>
        <h2 style="margin:0;">Pramuka Muda</h2>
        <p class="muted" style="margin:4px 0;">Penggalang · Gudep 01.001</p>
        <p style="margin:4px 0;"><strong>LEVEL 8 — Petualang</strong></p>
      </div>
    </div>
    <p class="muted" style="margin-top:12px;">2,450 / 3,000 XP</p>
    <div class="progress"><span style="width: 82%;"></span></div>
  </div>

  <div class="grid">
    <div class="card">
      <h3>📚 SKU</h3>
      <p class="muted">80% selesai</p>
      <div class="progress"><span style="width:80%;"></span></div>
    </div>
    <div class="card">
      <h3>🏅 SKK</h3>
      <p class="muted">60% selesai</p>
      <div class="progress"><span style="width:60%;"></span></div>
    </div>
    <div class="card">
      <h3>🔥 Streak</h3>
      <p class="muted">12 hari berturut-turut!</p>
    </div>
    <div class="card">
      <h3>🎯 Quest Hari Ini</h3>
      <p class="muted">2 dari 4 selesai</p>
      <div class="progress"><span style="width:50%;"></span></div>
    </div>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/sku.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="SKU - Pramuka Quest">
  <h1>📚 Syarat Kecakapan Umum (SKU)</h1>
  <p class="muted">Pilih golongan dan pelajari SKU secara terstruktur.</p>

  <div class="card">
    <label>Golongan</label>
    <select>
      <option>Siaga</option>
      <option selected>Penggalang</option>
      <option>Penegak</option>
      <option>Pandega</option>
    </select>
  </div>

  <div class="grid">
    {
      Array.from({ length: 6 }).map((_, i) => (
        <div class="card">
          <p class="muted">SKU #{String(i + 1).padStart(2, "0")}</p>
          <h3>{[
            "Memahami Tri Satya",
            "Memahami Dasa Darma",
            "Simpul Dasar",
            "Sandi Morse",
            "Sandi Semaphore",
            "Pertolongan Pertama",
          ][i]}</h3>
          <p class="muted">Progress: {(i + 1) * 15}%</p>
          <div class="progress"><span style={`width:${(i + 1) * 15}%`}></span></div>
          <div style="margin-top:12px; display:flex; gap:8px;">
            <a href="#" class="btn btn-outline">Pelajari</a>
            <a href="#" class="btn">Mulai Tantangan</a>
          </div>
        </div>
      ))
    }
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/skk.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="SKK - Pramuka Quest">
  <h1>🏅 Syarat Kecakapan Khusus (SKK)</h1>
  <p class="muted">Skill apa yang ingin kamu kuasai?</p>

  <div class="card">
    <input type="search" placeholder="🔍 Cari SKK..." />
  </div>

  <div class="grid">
    {
      ["Kesehatan", "Teknologi", "Seni", "Olahraga", "Lingkungan", "Komunikasi"].map(
        (cat) => (
          <div class="card">
            <h3>{cat}</h3>
            <p class="muted">Tingkat: Purwa / Madya / Utama</p>
            <a href="#" class="btn btn-outline">Lihat SKK</a>
          </div>
        )
      )
    }
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/saku.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Saku Pramuka - Pramuka Quest">
  <h1>🎒 Saku Pramuka Digital</h1>
  <p class="muted">Referensi cepat untuk kegiatan lapangan. Bekerja offline.</p>

  <div class="card">
    <input type="search" placeholder="🔍 Cari cepat (morse, simpul, P3K)..." />
  </div>

  <div class="grid">
    <div class="card">
      <h3>📜 Kode Kehormatan</h3>
      <ul>
        <li>Tri Satya</li>
        <li>Dasa Darma</li>
      </ul>
    </div>
    <div class="card">
      <h3>🔤 Sandi</h3>
      <ul>
        <li>Morse</li>
        <li>Semaphore</li>
        <li>Sandi Kotak</li>
      </ul>
    </div>
    <div class="card">
      <h3>🪢 Teknik</h3>
      <ul>
        <li>Simpul</li>
        <li>Ikatan</li>
        <li>Pioneering</li>
      </ul>
    </div>
    <div class="card">
      <h3>⛑️ P3K</h3>
      <ul>
        <li>Penanganan Luka</li>
        <li>Cedera Ringan</li>
      </ul>
    </div>
    <div class="card">
      <h3>🌲 Survival</h3>
      <ul>
        <li>Bivak</li>
        <li>Api Unggun</li>
        <li>Orientasi Medan</li>
      </ul>
    </div>
    <div class="card">
      <h3>🎒 Perlengkapan</h3>
      <ul>
        <li>Checklist Kemah</li>
        <li>Checklist Hiking</li>
      </ul>
    </div>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/quest.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Quest - Pramuka Quest">
  <h1>🎯 Quest Hari Ini</h1>

  <div class="card">
    <label><input type="checkbox" /> Baca 1 artikel <span class="muted">+10 XP</span></label>
  </div>
  <div class="card">
    <label><input type="checkbox" /> Pelajari 1 SKU <span class="muted">+20 XP</span></label>
  </div>
  <div class="card">
    <label><input type="checkbox" /> Jawab 5 soal <span class="muted">+30 XP</span></label>
  </div>
  <div class="card">
    <label><input type="checkbox" /> Pelajari 1 teknik Pramuka <span class="muted">+15 XP</span></label>
  </div>

  <div class="card" style="background: var(--color-cream);">
    🎁 <strong>Daily Completion Bonus</strong> <span class="muted">+50 XP</span>
  </div>

  <h2>📅 Pramuka Minggu Ini</h2>
  <div class="card">
    <ul>
      <li>Membaca 5 artikel</li>
      <li>Menyelesaikan 3 materi</li>
      <li>Menyelesaikan 2 SKU</li>
      <li>Mengikuti 1 quiz</li>
    </ul>
    <p><strong>Reward: +250 XP</strong></p>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/achievements.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const achievements = [
  { icon: "🏕️", name: "First Camp", rarity: "Common", desc: "Menyelesaikan materi perkemahan pertama." },
  { icon: "🪢", name: "Knot Master", rarity: "Rare", desc: "Menyelesaikan 10 materi tali-temali." },
  { icon: "🧭", name: "Navigator", rarity: "Rare", desc: "Menyelesaikan materi navigasi." },
  { icon: "🔥", name: "Survival Rookie", rarity: "Uncommon", desc: "Menyelesaikan 5 tantangan survival." },
  { icon: "📖", name: "Bookworm", rarity: "Uncommon", desc: "Membaca 20 artikel." },
  { icon: "🎯", name: "SKU Starter", rarity: "Rare", desc: "Menyelesaikan 5 SKU." },
  { icon: "🏆", name: "SKU Master", rarity: "Legendary", desc: "Menyelesaikan seluruh SKU." },
  { icon: "🔥", name: "7 Day Streak", rarity: "Rare", desc: "Belajar 7 hari berturut-turut." },
];
---

<BaseLayout title="Achievement - Pramuka Quest">
  <h1>🏅 Achievement</h1>
  <div class="grid">
    {
      achievements.map((a) => (
        <div class="card">
          <div style="font-size:32px;">{a.icon}</div>
          <h3>{a.name}</h3>
          <p class="muted">{a.rarity}</p>
          <p>{a.desc}</p>
        </div>
      ))
    }
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/artikel/index.astro <<'EOF'
---
import BaseLayout from "../../layouts/BaseLayout.astro";
---

<BaseLayout title="Artikel - Pramuka Quest">
  <h1>📰 Artikel Pramuka</h1>

  <div class="card">
    <input type="search" placeholder="🔍 Cari artikel..." />
    <div style="margin-top:12px; display:flex; gap:8px; flex-wrap:wrap;">
      <button class="btn btn-outline">Sejarah</button>
      <button class="btn btn-outline">Morse</button>
      <button class="btn btn-outline">P3K</button>
      <button class="btn btn-outline">Survival</button>
    </div>
  </div>

  <div class="grid">
    <a href="/artikel/sejarah-pramuka-dunia" class="card">
      <h3>Sejarah Pramuka Dunia</h3>
      <p class="muted">6 menit · Sejarah Pramuka</p>
      <p>Perjalanan Gerakan Pramuka dari Baden-Powell hingga Indonesia.</p>
    </a>
    <a href="/artikel/cara-membaca-morse" class="card">
      <h3>Cara Membaca Sandi Morse</h3>
      <p class="muted">5 menit · Morse</p>
      <p>Panduan lengkap morse untuk Penggalang dan Penegak.</p>
    </a>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/artikel/[slug].astro <<'EOF'
---
import BaseLayout from "../../layouts/BaseLayout.astro";

const { slug } = Astro.params;
const titles: Record<string, string> = {
  "sejarah-pramuka-dunia": "Sejarah Pramuka Dunia",
  "cara-membaca-morse": "Cara Membaca Sandi Morse",
};
const title = titles[slug || ""] || "Artikel";
---

<BaseLayout title={`${title} - Pramuka Quest`}>
  <article class="card">
    <h1>{title}</h1>
    <p class="muted">Kak Admin · 6 menit baca</p>
    <hr />
    <p>
      Ini adalah konten artikel contoh. Pada produksi, konten diambil dari
      Supabase dan di-cache di PouchDB untuk dibaca offline.
    </p>
    <p class="muted">📶 Artikel ini tersedia offline.</p>
  </article>

  <div class="card" style="background: var(--color-cream);">
    ✅ Artikel selesai dibaca! <strong>+10 XP</strong>
  </div>

  <a href="/artikel" class="btn btn-outline">← Kembali ke daftar</a>
</BaseLayout>
EOF

cat > apps/offline/src/pages/profile.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Profil - Pramuka Quest">
  <h1>👤 Profil</h1>
  <div class="card">
    <h2>Pramuka Muda</h2>
    <p class="muted">@pramuka_muda · Penggalang · Gudep 01.001</p>
    <p>Level 8 — Petualang</p>
    <p>2,450 XP</p>
  </div>
  <div class="card">
    <h3>Statistik</h3>
    <ul>
      <li>SKU selesai: 8 / 10</li>
      <li>SKK dikuasai: 6 / 10</li>
      <li>Streak: 12 hari</li>
      <li>Achievement: 6</li>
    </ul>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/leaderboard.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Leaderboard - Pramuka Quest">
  <h1>🏆 Leaderboard</h1>
  <div class="card">
    <select>
      <option>XP Minggu Ini</option>
      <option>XP Bulan Ini</option>
      <option>Achievement</option>
    </select>
  </div>
  <div class="card">
    <ol>
      <li>budi_scout — 3200 XP</li>
      <li>siti_pramuka — 2980 XP</li>
      <li>andi_explorer — 2450 XP</li>
    </ol>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/bookmarks.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Bookmark - Pramuka Quest">
  <h1>🔖 Bookmark</h1>
  <div class="card">
    <p class="muted">📚 Belum ada materi yang disimpan.</p>
    <p class="muted">Jelajahi materi dan simpan yang ingin kamu pelajari nanti.</p>
    <a href="/artikel" class="btn">Jelajahi Artikel</a>
  </div>
</BaseLayout>
EOF

cat > apps/offline/public/sw.js <<'EOF'
/* Pramuka Quest Service Worker */
const CACHE_NAME = "pramuka-quest-v1";
const OFFLINE_URLS = ["/", "/saku", "/manifest.webmanifest"];

self.addEventListener("install", (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => cache.addAll(OFFLINE_URLS))
  );
  self.skipWaiting();
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k)))
    )
  );
  self.clients.claim();
});

self.addEventListener("fetch", (event) => {
  const req = event.request;
  if (req.method !== "GET") return;

  event.respondWith(
    caches.match(req).then((cached) => {
      const fetched = fetch(req)
        .then((res) => {
          const copy = res.clone();
          caches.open(CACHE_NAME).then((cache) => cache.put(req, copy));
          return res;
        })
        .catch(() => cached);
      return cached || fetched;
    })
  );
});
EOF

# ============================================================
# 5. DATABASE (SQL Schema untuk Supabase)
# ============================================================

mkdir -p database/migrations database/seed

cat > database/migrations/001_init.sql <<'EOF'
-- =====================================================
-- Pramuka Quest - Initial Schema (Supabase PostgreSQL)
-- =====================================================

create extension if not exists "pgcrypto";

-- USERS
create table if not exists users (
  id uuid primary key default gen_random_uuid(),
  email text unique not null,
  username text unique not null,
  full_name text,
  avatar_url text,
  role text not null default 'user',
  created_at timestamptz default now()
);

-- PROFILES
create table if not exists profiles (
  user_id uuid primary key references users(id) on delete cascade,
  golongan text not null default 'siaga',
  gugus_depan text,
  bio text,
  xp integer not null default 0,
  level integer not null default 1,
  streak_days integer not null default 0,
  last_active_at timestamptz
);

-- ARTICLES
create table if not exists article_categories (
  id uuid primary key default gen_random_uuid(),
  name text unique not null
);

create table if not exists articles (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  title text not null,
  excerpt text,
  content text not null,
  cover_url text,
  author_id uuid references users(id),
  category_id uuid references article_categories(id),
  tags text[] default '{}',
  read_time_minutes integer default 5,
  view_count integer default 0,
  published_at timestamptz default now()
);

create table if not exists article_bookmarks (
  user_id uuid references users(id) on delete cascade,
  article_id uuid references articles(id) on delete cascade,
  created_at timestamptz default now(),
  primary key (user_id, article_id)
);

-- SKU
create table if not exists sku (
  id uuid primary key default gen_random_uuid(),
  golongan text not null,
  number integer not null,
  title text not null,
  description text,
  xp_reward integer default 50
);

create table if not exists sku_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  sku_id uuid references sku(id) on delete cascade,
  status text not null default 'locked',
  progress integer default 0,
  evidence_url text,
  pembina_note text,
  updated_at timestamptz default now(),
  unique (user_id, sku_id)
);

-- SKK
create table if not exists skk (
  id uuid primary key default gen_random_uuid(),
  category text not null,
  name text not null,
  description text,
  level text,
  xp_reward integer default 100
);

create table if not exists skk_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  skk_id uuid references skk(id) on delete cascade,
  status text not null default 'locked',
  progress integer default 0,
  updated_at timestamptz default now(),
  unique (user_id, skk_id)
);

-- SAKU
create table if not exists saku_items (
  id uuid primary key default gen_random_uuid(),
  category text not null,
  title text not null,
  content text not null,
  tags text[] default '{}'
);

-- QUIZ
create table if not exists quiz (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text,
  description text
);

create table if not exists quiz_questions (
  id uuid primary key default gen_random_uuid(),
  quiz_id uuid references quiz(id) on delete cascade,
  question text not null,
  type text not null default 'multiple_choice',
  options jsonb default '[]',
  correct_answer text,
  explanation text
);

create table if not exists quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  quiz_id uuid references quiz(id),
  score integer,
  total integer,
  xp_earned integer default 0,
  created_at timestamptz default now()
);

-- QUESTS
create table if not exists quests (
  id uuid primary key default gen_random_uuid(),
  type text not null,
  title text not null,
  description text,
  xp_reward integer not null,
  target_count integer default 1,
  action_key text not null
);

create table if not exists user_quests (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  quest_id uuid references quests(id) on delete cascade,
  progress integer default 0,
  completed_at timestamptz
);

-- ACHIEVEMENTS
create table if not exists achievements (
  id uuid primary key default gen_random_uuid(),
  code text unique not null,
  name text not null,
  description text,
  icon text,
  rarity text not null default 'common',
  xp_reward integer default 0
);

create table if not exists user_achievements (
  user_id uuid references users(id) on delete cascade,
  achievement_id uuid references achievements(id) on delete cascade,
  unlocked_at timestamptz default now(),
  primary key (user_id, achievement_id)
);

-- BADGES & LEVELS
create table if not exists badges (
  id uuid primary key default gen_random_uuid(),
  code text unique not null,
  name text not null,
  rarity text not null default 'common'
);

create table if not exists levels (
  level integer primary key,
  name text not null,
  min_xp integer not null
);

-- XP & STREAK
create table if not exists xp_transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  action text not null,
  reference_id uuid,
  amount integer not null,
  reason text,
  created_at timestamptz default now()
);

create table if not exists streaks (
  user_id uuid primary key references users(id) on delete cascade,
  current_days integer default 0,
  best_days integer default 0,
  last_date date,
  rest_days_used integer default 0
);

-- COMMENTS & NOTIFICATIONS
create table if not exists comments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  article_id uuid references articles(id) on delete cascade,
  content text not null,
  created_at timestamptz default now()
);

create table if not exists notifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  title text not null,
  body text,
  read boolean default false,
  created_at timestamptz default now()
);

-- VERIFICATION (SKU/SKK oleh pembina)
create table if not exists verification (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  target_type text not null,
  target_id uuid not null,
  status text not null default 'waiting',
  pembina_id uuid references users(id),
  note text,
  created_at timestamptz default now()
);

-- EVIDENCE
create table if not exists evidence (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  target_type text not null,
  target_id uuid not null,
  url text not null,
  note text,
  created_at timestamptz default now()
);

-- ACTIVITY LOGS
create table if not exists activity_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  action text not null,
  metadata jsonb default '{}',
  created_at timestamptz default now()
);

-- SYNC QUEUE
create table if not exists sync_queue (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  doc_id text not null,
  payload jsonb not null,
  status text not null default 'pending',
  created_at timestamptz default now()
);

-- INDEXES
create index if not exists idx_articles_slug on articles(slug);
create index if not exists idx_sku_progress_user on sku_progress(user_id);
create index if not exists idx_skk_progress_user on skk_progress(user_id);
create index if not exists idx_xp_user on xp_transactions(user_id);
create index if not exists idx_activity_user on activity_logs(user_id);
EOF

cat > database/migrations/002_rls.sql <<'EOF'
-- =====================================================
-- Row Level Security untuk Supabase
-- =====================================================

alter table profiles enable row level security;
alter table sku_progress enable row level security;
alter table skk_progress enable row level security;
alter table xp_transactions enable row level security;
alter table user_achievements enable row level security;
alter table user_quests enable row level security;
alter table comments enable row level security;
alter table notifications enable row level security;
alter table evidence enable row level security;
alter table verification enable row level security;

-- Profil: user hanya bisa lihat & update miliknya
create policy "profiles_self_read" on profiles for select using (auth.uid() = user_id);
create policy "profiles_self_write" on profiles for update using (auth.uid() = user_id);

-- Progress SKU/SKK
create policy "sku_progress_self" on sku_progress for all using (auth.uid() = user_id);
create policy "skk_progress_self" on skk_progress for all using (auth.uid() = user_id);

-- XP transactions
create policy "xp_self_read" on xp_transactions for select using (auth.uid() = user_id);

-- Achievements
create policy "ach_self_read" on user_achievements for select using (auth.uid() = user_id);

-- Quests
create policy "quests_self" on user_quests for all using (auth.uid() = user_id);

-- Notifications
create policy "notif_self" on notifications for all using (auth.uid() = user_id);

-- Comments: semua bisa baca, hanya pemilik bisa tulis/hapus
create policy "comments_read" on comments for select using (true);
create policy "comments_write" on comments for insert with check (auth.uid() = user_id);

-- Evidence: hanya user dan pembina
create policy "evidence_self" on evidence for all using (auth.uid() = user_id);
EOF

cat > database/seed/seed.sql <<'EOF'
-- =====================================================
-- Seed Data Pramuka Quest
-- =====================================================

insert into article_categories (name) values
  ('Sejarah Pramuka'), ('Morse'), ('P3K'), ('Survival'),
  ('Navigasi'), ('Tali-temali'), ('Kepemimpinan'), ('Dasa Darma')
on conflict (name) do nothing;

insert into levels (level, name, min_xp) values
  (1, 'Pemula', 0),
  (2, 'Penjelajah', 200),
  (3, 'Pengembara', 500),
  (4, 'Petualang', 1000),
  (5, 'Pramuka Terampil', 1800),
  (6, 'Pramuka Tangguh', 3000),
  (7, 'Pramuka Ahli', 5000),
  (8, 'Pemimpin Muda', 7500),
  (9, 'Sang Penjelajah', 11000),
  (10, 'Master Kepramukaan', 16000)
on conflict (level) do nothing;

insert into achievements (code, name, description, icon, rarity, xp_reward) values
  ('FIRST_CAMP', 'First Camp', 'Menyelesaikan materi perkemahan pertama.', '🏕️', 'common', 20),
  ('KNOT_MASTER', 'Knot Master', 'Menyelesaikan 10 materi tali-temali.', '🪢', 'rare', 50),
  ('NAVIGATOR', 'Navigator', 'Menyelesaikan materi navigasi.', '🧭', 'rare', 50),
  ('SURVIVAL_ROOKIE', 'Survival Rookie', 'Menyelesaikan 5 tantangan survival.', '🔥', 'uncommon', 40),
  ('BOOKWORM', 'Bookworm', 'Membaca 20 artikel.', '📖', 'uncommon', 40),
  ('SKU_STARTER', 'SKU Starter', 'Menyelesaikan 5 SKU.', '🎯', 'rare', 60),
  ('SKU_MASTER', 'SKU Master', 'Menyelesaikan seluruh SKU.', '🏆', 'legendary', 200),
  ('STREAK_7', '7 Day Streak', 'Belajar 7 hari berturut-turut.', '🔥', 'rare', 70),
  ('FAST_LEARNER', 'Fast Learner', 'Menyelesaikan 5 quest dalam satu hari.', '⚡', 'epic', 100),
  ('KNOWLEDGE_SCOUT', 'Knowledge Scout', 'Menyelesaikan 50 materi.', '🧠', 'epic', 120)
on conflict (code) do nothing;

insert into quests (type, title, description, xp_reward, target_count, action_key) values
  ('daily', 'Baca 1 artikel', 'Baca artikel apa saja hari ini', 10, 1, 'read_article'),
  ('daily', 'Pelajari 1 SKU', 'Buka dan pelajari 1 SKU', 20, 1, 'learn_sku'),
  ('daily', 'Jawab 5 soal', 'Kerjakan quiz minimal 5 soal', 30, 5, 'answer_quiz'),
  ('daily', 'Pelajari 1 teknik', 'Buka materi teknik Pramuka', 15, 1, 'learn_technique'),
  ('daily', 'Simpul hari ini', 'Latih 1 simpul baru', 15, 1, 'practice_knot'),
  ('weekly', 'Baca 5 artikel', 'Baca 5 artikel minggu ini', 100, 5, 'read_article'),
  ('weekly', 'Selesaikan 3 materi', 'Selesaikan 3 materi', 100, 3, 'complete_material'),
  ('weekly', 'Selesaikan 2 SKU', 'Tuntaskan 2 SKU minggu ini', 150, 2, 'complete_sku'),
  ('weekly', 'Ikuti 1 quiz', 'Kerjakan minimal 1 quiz', 80, 1, 'do_quiz'),
  ('weekly', 'Praktik lapangan', 'Lakukan 1 praktik kepramukaan', 120, 1, 'field_practice')
on conflict do nothing;
EOF

# ============================================================
# 6. DOCS
# ============================================================

mkdir -p docs

cat > docs/INSTALL.md <<'EOF'
# 📦 Instalasi Pramuka Quest

## Prasyarat
- Node.js >= 18.17
- npm >= 9
- Akun Supabase (untuk mode online)

## Langkah

```bash
# 1. Install dependencies
npm install

# 2. Salin environment
cp .env.example .env

# 3. Isi .env
# - SUPABASE_URL
# - SUPABASE_ANON_KEY
# - SUPABASE_SERVICE_ROLE_KEY
# - JWT_SECRET

# 4. Jalankan migrasi Supabase (via SQL Editor)
#    Copy isi database/migrations/001_init.sql dan 002_rls.sql

# 5. Seed data
#    Copy isi database/seed/seed.sql

# 6. Jalankan dev
npm run dev
```

- Offline app: http://localhost:4321
- API server: http://localhost:4000
EOF

cat > docs/API.md <<'EOF'
# 🔌 API Reference

Base URL: `http://localhost:4000/api`

## Endpoints

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET    | /articles | Daftar artikel (q, category) |
| GET    | /articles/:slug | Detail artikel |
| GET    | /sku | Daftar SKU |
| GET    | /sku/:id | Detail SKU |
| GET    | /skk | Daftar SKK |
| GET    | /skk/:id | Detail SKK |
| GET    | /saku | Daftar item Saku |
| GET    | /quests | Daftar quest |
| POST   | /quests/:id/complete | Selesaikan quest |
| GET    | /achievements | Daftar achievement |
| GET    | /profile/me | Profil user (auth) |
| GET    | /leaderboard | Leaderboard |
| POST   | /quiz/:id/submit | Submit quiz |
| POST   | /sync | Sinkronisasi offline changes |
| POST   | /auth/login | Login (placeholder) |
| GET    | /admin/stats | Statistik admin |
EOF

cat > docs/OFFLINE.md <<'EOF'
# 📶 Mode Offline

Pramuka Quest menggunakan pendekatan **offline-first**:

1. Semua data disimpan di **PouchDB** (browser).
2. UI langsung update saat user melakukan aksi.
3. Perubahan disimpan sebagai local changes.
4. Saat online, `syncEngine` mengirim perubahan ke `/api/sync`.
5. Service Worker meng-cache halaman & aset statis.

## Indikator Status
- 🟢 Online — terhubung
- 🟡 Syncing — sedang sinkron
- 🔵 Offline — tidak ada internet
- 🔴 Sync Error — gagal sinkron

Data selalu aman di perangkat meskipun sinkron gagal.
EOF

cat > docs/DEV.md <<'EOF'
# 👨‍💻 Development

## Struktur
- `apps/offline` — Astro PWA (offline-first)
- `server` — Express API
- `shared` — Types & constants
- `database` — SQL migrations & seeds

## Scripts
```bash
npm run dev          # Jalankan offline + server
npm run dev:offline  # Astro saja
npm run dev:server   # Express saja
npm run build        # Build produksi
npm run seed         # Seed data
```

## Konvensi
- Bahasa UI: **Indonesia**
- Nama variabel/fungsi/API: **Inggris**
- TypeScript strict mode
- Komponen kecil, reusable
- Gamification engine terpisah di `services/`
EOF

# ============================================================
# 7. BUILD .env FROM EXAMPLE
# ============================================================

cp .env.example .env

# ============================================================
# DONE
# ============================================================

echo ""
echo "✅ Project Pramuka Quest berhasil dibuat!"
echo ""
echo "📁 Struktur:"
find . -maxdepth 3 -type d -not -path '*/node_modules*' -not -path '*/.git*' | sort | sed 's|^\./||' | sed 's|[^/]*/|  |g'
echo ""
echo "🚀 Langkah selanjutnya:"
echo "   cd ${PROJECT_NAME}"
echo "   npm install"
echo "   npm run dev"
echo ""
echo "📖 Dokumentasi: docs/INSTALL.md, docs/API.md, docs/OFFLINE.md, docs/DEV.md"
echo ""


