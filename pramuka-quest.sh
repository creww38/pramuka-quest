
#!/usr/bin/env bash
# ============================================================
# Pramuka Quest - Complete Bootstrap Script
# ============================================================
# Script ini membuat seluruh project Pramuka Quest dari nol:
#   - Monorepo (npm workspaces)
#   - Astro PWA offline-first (Neo-Brutalism v2, tanpa emoji)
#   - Express.js API server
#   - Shared types & constants
#   - Database schema (Supabase SQL)
#   - Dokumentasi
#
# Cara pakai:
#   chmod +x pramuka-quest.sh
#   ./pramuka-quest.sh
# ============================================================

set -euo pipefail

PROJECT_NAME="pramuka-quest"
ROOT_DIR="$(pwd)/${PROJECT_NAME}"

echo "Membuat project: ${PROJECT_NAME}"
echo "Lokasi: ${ROOT_DIR}"

if [ -d "$ROOT_DIR" ]; then
  echo "Folder ${PROJECT_NAME} sudah ada. Hapus dulu atau jalankan dari folder lain."
  exit 1
fi

mkdir -p "$ROOT_DIR"
cd "$ROOT_DIR"

# ============================================================
# 0. BUAT SEMUA FOLDER TERLEBIH DAHULU
# ============================================================

mkdir -p apps/offline/src/components
mkdir -p apps/offline/src/layouts
mkdir -p apps/offline/src/pages/artikel
mkdir -p apps/offline/src/stores
mkdir -p apps/offline/src/services
mkdir -p apps/offline/src/db
mkdir -p apps/offline/src/sync
mkdir -p apps/offline/src/utils
mkdir -p apps/offline/src/styles
mkdir -p apps/offline/public

mkdir -p server/src/controllers
mkdir -p server/src/routes
mkdir -p server/src/middleware
mkdir -p server/src/services
mkdir -p server/src/models
mkdir -p server/src/utils
mkdir -p server/src/config
mkdir -p server/src/db

mkdir -p shared/src
mkdir -p database/migrations
mkdir -p database/seed
mkdir -p docs

echo "Struktur folder dibuat."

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
# Pramuka Quest - Environment Variables

# Server
NODE_ENV=development
PORT=4000
JWT_SECRET=change-me-in-production

# Supabase (online mode)
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key

# Offline (Astro)
PUBLIC_API_URL=http://localhost:4000
PUBLIC_SUPABASE_URL=
PUBLIC_SUPABASE_ANON_KEY=
EOF

cat > README.md <<'EOF'
# Pramuka Quest

Platform pembelajaran & komunitas Pramuka berbasis gamifikasi.

Konsep: Duolingo + LMS + Wiki Pramuka + Digital Scout Handbook.

## Quick Start

```bash
npm install
cp .env.example .env
npm run dev
```

- Offline app (Astro): http://localhost:4321
- API server (Express): http://localhost:4000

## Struktur

```
pramuka-quest/
  apps/offline/    # Astro PWA (offline-first, Neo-Brutalism)
  server/          # Express.js API
  shared/          # Shared types & constants
  database/        # Migrations & seeds
  docs/            # Dokumentasi
```

## Dokumentasi

Lihat folder `docs/`.
EOF

# ============================================================
# 2. SHARED PACKAGE
# ============================================================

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
  console.log(`Pramuka Quest API running at http://localhost:${PORT}`);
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

cat > server/src/routes/articles.ts <<'EOF'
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
  { id: "ach1", code: "FIRST_CAMP", name: "First Camp", description: "Menyelesaikan materi perkemahan pertama.", icon: "FC", rarity: "common", xpReward: 20 },
  { id: "ach2", code: "KNOT_MASTER", name: "Knot Master", description: "Menyelesaikan 10 materi tali-temali.", icon: "KM", rarity: "rare", xpReward: 50 },
  { id: "ach3", code: "NAVIGATOR", name: "Navigator", description: "Menyelesaikan materi navigasi.", icon: "NV", rarity: "rare", xpReward: 50 },
  { id: "ach4", code: "SURVIVAL_ROOKIE", name: "Survival Rookie", description: "Menyelesaikan 5 tantangan survival.", icon: "SR", rarity: "uncommon", xpReward: 40 },
  { id: "ach5", code: "BOOKWORM", name: "Bookworm", description: "Membaca 20 artikel.", icon: "BW", rarity: "uncommon", xpReward: 40 },
  { id: "ach6", code: "SKU_STARTER", name: "SKU Starter", description: "Menyelesaikan 5 SKU.", icon: "SS", rarity: "rare", xpReward: 60 },
  { id: "ach7", code: "SKU_MASTER", name: "SKU Master", description: "Menyelesaikan seluruh SKU.", icon: "SM", rarity: "legendary", xpReward: 200 },
  { id: "ach8", code: "STREAK_7", name: "7 Day Streak", description: "Belajar 7 hari berturut-turut.", icon: "7D", rarity: "rare", xpReward: 70 },
  { id: "ach9", code: "FAST_LEARNER", name: "Fast Learner", description: "Menyelesaikan 5 quest dalam satu hari.", icon: "FL", rarity: "epic", xpReward: 100 },
  { id: "ach10", code: "KNOWLEDGE_SCOUT", name: "Knowledge Scout", description: "Menyelesaikan 50 materi.", icon: "KS", rarity: "epic", xpReward: 120 },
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

router.post("/register", (_req, res) => {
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

cat > server/src/db/seed.ts <<'EOF'
console.log("Seeding Pramuka Quest data...");
console.log("Articles: 10");
console.log("Materials: 20");
console.log("SKU: 10");
console.log("SKK: 10");
console.log("Saku: 30");
console.log("Quiz: 5");
console.log("Achievements: 10");
console.log("Quests: 10");
console.log("Levels: 10");
console.log("Seed selesai.");
EOF

# ============================================================
# 4. OFFLINE APP (Astro + PWA + PouchDB + Neo-Brutalism v2)
# ============================================================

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
    "alpinejs": "^3.14.1",
    "astro": "^4.15.0",
    "pouchdb-browser": "^8.0.1"
  },
  "devDependencies": {
    "typescript": "^5.4.5"
  }
}
EOF

cat > apps/offline/astro.config.mjs <<'EOF'
import { defineConfig } from "astro/config";
import alpinejs from "@astrojs/alpinejs";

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
  "background_color": "#ece7ff",
  "theme_color": "#8b5cf6",
  "icons": [
    { "src": "/icon-192.png", "sizes": "192x192", "type": "image/png" },
    { "src": "/icon-512.png", "sizes": "512x512", "type": "image/png" }
  ]
}
EOF

cat > apps/offline/public/sw.js <<'EOF'
/* Pramuka Quest - Service Worker */
const CACHE_NAME = "pramuka-quest-nb-v2";
const OFFLINE_URLS = ["/", "/saku", "/sku", "/manifest.webmanifest"];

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

# --- GLOBAL CSS (NEO-BRUTALISM V2) ---

cat > apps/offline/src/styles/global.css <<'EOF'
/* =====================================================
   Pramuka Quest - Neo-Brutalism Design System v2
   ===================================================== */

@import url("https://fonts.googleapis.com/css2?family=Syne:wght@600;700;800&family=Space+Grotesk:wght@400;500;600;700&family=DM+Mono:wght@400;500&display=swap");

:root {
  --bg: #ece7ff;
  --ink: #16101f;
  --paper: #ffffff;

  --violet: #8b5cf6;
  --pink: #ff4d97;
  --teal: #14d6c4;
  --yellow: #ffd633;
  --lime: #b4e82a;
  --orange: #ff7a3d;

  --bd: 3px solid var(--ink);
  --sh: 6px 6px 0 var(--ink);
  --sh-lg: 9px 9px 0 var(--ink);
  --sh-sm: 4px 4px 0 var(--ink);

  --display: "Syne", sans-serif;
  --sans: "Space Grotesk", system-ui, sans-serif;
  --mono: "DM Mono", monospace;
}

[data-theme="dark"] {
  --bg: #1a1424;
  --ink: #f3eefc;
  --paper: #241b33;
  --bd: 3px solid var(--ink);
  --sh: 6px 6px 0 var(--ink);
  --sh-lg: 9px 9px 0 var(--ink);
  --sh-sm: 4px 4px 0 var(--ink);
}

*,
*::before,
*::after {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

html { scroll-behavior: smooth; }

body {
  background: var(--bg);
  color: var(--ink);
  font-family: var(--sans);
  font-size: 15px;
  line-height: 1.5;
  -webkit-font-smoothing: antialiased;
  background-image: radial-gradient(var(--ink) 1.2px, transparent 1.2px);
  background-size: 26px 26px;
  background-position: -13px -13px;
  padding-bottom: 80px;
}

a { color: inherit; text-decoration: none; }
button { font-family: inherit; cursor: pointer; }
img { display: block; max-width: 100%; }

::selection { background: var(--yellow); color: var(--ink); }

/* MARQUEE */
.marquee {
  background: var(--ink);
  color: var(--bg);
  border-bottom: var(--bd);
  overflow: hidden;
  white-space: nowrap;
  padding: 9px 0;
}
.marquee-track {
  display: inline-flex;
  gap: 40px;
  animation: scroll 25s linear infinite;
  font-family: var(--mono);
  font-size: 12.5px;
  font-weight: 500;
  letter-spacing: 0.1em;
  padding-left: 40px;
}
@keyframes scroll { to { transform: translateX(-50%); } }

/* HEADER */
.site-header {
  position: sticky;
  top: 0;
  z-index: 50;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
  padding: 14px 26px;
  background: var(--bg);
  border-bottom: var(--bd);
  flex-wrap: wrap;
}
.logo {
  display: flex;
  align-items: center;
  gap: 10px;
  font-family: var(--display);
  font-weight: 800;
  font-size: 22px;
  letter-spacing: -0.02em;
}
.logo-icon {
  display: grid;
  place-items: center;
  width: 38px;
  height: 38px;
  background: var(--yellow);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  transform: rotate(-4deg);
}
.logo-icon svg { fill: var(--ink); }
.main-nav { display: flex; gap: 6px; flex-wrap: wrap; }
.main-nav a {
  font-family: var(--mono);
  font-size: 13px;
  font-weight: 500;
  padding: 8px 14px;
  border: 2px solid transparent;
  transition: all 0.15s;
}
.main-nav a:hover { border-color: var(--ink); background: var(--paper); }
.main-nav a.active {
  background: var(--violet);
  color: var(--paper);
  border-color: var(--ink);
  box-shadow: var(--sh-sm);
}
.header-actions { display: flex; gap: 10px; align-items: center; }
.theme-btn,
.sync-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--paper);
  color: var(--ink);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  padding: 10px 12px;
  font-family: var(--display);
  font-weight: 800;
  font-size: 13px;
  letter-spacing: 0.04em;
  transition: all 0.12s;
}
.theme-btn:hover,
.sync-btn:hover { transform: translate(-2px, -2px); box-shadow: var(--sh); }
.theme-btn:active,
.sync-btn:active { transform: translate(2px, 2px); box-shadow: 2px 2px 0 var(--ink); }
.sync-btn .dot {
  display: inline-block;
  width: 10px;
  height: 10px;
  border: 2px solid var(--ink);
  margin-right: 6px;
  vertical-align: middle;
}
.sync-btn[data-status="online"] .dot  { background: var(--lime); }
.sync-btn[data-status="offline"] .dot { background: var(--teal); }
.sync-btn[data-status="syncing"] .dot { background: var(--yellow); }
.sync-btn[data-status="error"] .dot   { background: var(--pink); }

/* HERO */
.hero {
  max-width: 1240px;
  margin: 0 auto;
  padding: 40px 26px 30px;
  display: grid;
  grid-template-columns: 1fr 280px;
  gap: 26px;
  align-items: stretch;
}
.hero-main { position: relative; }
.hero-sticker {
  position: absolute;
  top: -6px;
  right: 20px;
  background: var(--lime);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  font-family: var(--display);
  font-weight: 800;
  font-size: 16px;
  line-height: 0.95;
  text-align: center;
  padding: 12px 14px;
  transform: rotate(8deg);
  z-index: 2;
}
.hero-title {
  font-family: var(--display);
  font-weight: 800;
  font-size: clamp(3rem, 10vw, 7.5rem);
  line-height: 0.86;
  letter-spacing: -0.03em;
}
.hero-title .outline {
  color: transparent;
  -webkit-text-stroke: 3px var(--ink);
}
.hero-sub {
  margin-top: 22px;
  font-size: 17px;
  max-width: 460px;
  font-weight: 500;
}
.hero-sub b { background: var(--yellow); padding: 0 4px; box-decoration-break: clone; }

.hero-card {
  background: var(--violet);
  border: var(--bd);
  box-shadow: var(--sh);
  color: var(--paper);
  padding: 18px;
  display: flex;
  flex-direction: column;
}
.hc-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-family: var(--mono);
  font-size: 12px;
  padding: 7px 0;
  border-bottom: 1.5px solid rgba(255, 255, 255, 0.25);
}
.hc-big {
  font-family: var(--display);
  font-weight: 800;
  font-size: 2.6rem;
  margin-top: auto;
  padding-top: 16px;
  line-height: 1;
}
.hc-cat { font-size: 13px; opacity: 0.85; margin-top: 4px; }

/* GRID */
.grid {
  max-width: 1240px;
  margin: 0 auto;
  padding: 10px 26px 60px;
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 22px;
}
.grid-3 { grid-template-columns: repeat(3, 1fr); }
.grid-2 { grid-template-columns: repeat(2, 1fr); }

/* ITEM CARD */
.item {
  background: var(--c, var(--paper));
  border: var(--bd);
  box-shadow: var(--sh);
  display: flex;
  flex-direction: column;
  overflow: hidden;
  transition: transform 0.15s, box-shadow 0.15s;
}
.item:hover { transform: translate(-3px, -3px); box-shadow: var(--sh-lg); }
.item-wide { grid-column: span 2; }
.item-media {
  position: relative;
  border-bottom: var(--bd);
  background: var(--paper);
  aspect-ratio: 1 / 1;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
}
.item-wide .item-media { aspect-ratio: 2 / 1; }
.item-media figure {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}
.item-media img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}
.item-media .icon-lg {
  font-family: var(--display);
  font-size: 3.2rem;
  font-weight: 800;
  color: var(--ink);
  letter-spacing: -0.05em;
  text-align: center;
  line-height: 1;
}
.tag {
  position: absolute;
  top: 12px;
  left: 12px;
  font-family: var(--display);
  font-weight: 800;
  font-size: 12px;
  letter-spacing: 0.04em;
  padding: 6px 10px;
  border: var(--bd);
  box-shadow: var(--sh-sm);
  z-index: 2;
  transform: rotate(-4deg);
  text-transform: uppercase;
}
.tag-new     { background: var(--lime); }
.tag-ship    { background: var(--teal); }
.tag-hot     { background: var(--pink); color: var(--paper); }
.tag-limited { background: var(--orange); }
.tag-rare    { background: var(--violet); color: var(--paper); }
.tag-done    { background: var(--ink); color: var(--paper); }

.item-body {
  padding: 16px;
  display: flex;
  flex-direction: column;
  flex: 1;
  gap: 10px;
}
.item-head {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 10px;
}
.item-head h3 {
  font-family: var(--display);
  font-weight: 800;
  font-size: 1.4rem;
  line-height: 1;
  letter-spacing: -0.02em;
}
.price-tag,
.xp-tag {
  font-family: var(--display);
  font-weight: 800;
  font-size: 1rem;
  background: var(--ink);
  color: var(--paper);
  padding: 5px 10px;
  transform: rotate(3deg);
  white-space: nowrap;
  box-shadow: var(--sh-sm);
}
.description {
  font-size: 13px;
  font-weight: 500;
  line-height: 1.5;
  color: var(--ink);
  opacity: 0.85;
}

/* OPTIONS */
.item-options {
  display: grid;
  grid-template-columns: 1fr 64px;
  gap: 8px;
  margin-top: auto;
}
.item-options.three { grid-template-columns: 1fr 1fr 56px; }
.item-options.solo  { grid-template-columns: 90px; }
.field { display: flex; flex-direction: column; gap: 4px; }
.field label {
  font-family: var(--mono);
  font-size: 10px;
  font-weight: 500;
  text-transform: uppercase;
  letter-spacing: 0.05em;
}
.field select,
.field input {
  appearance: none;
  width: 100%;
  font-family: var(--sans);
  font-size: 13px;
  font-weight: 600;
  color: var(--ink);
  background: var(--paper);
  border: var(--bd);
  padding: 8px 9px;
  cursor: pointer;
  transition: box-shadow 0.12s, transform 0.12s;
}
.field select:focus,
.field input:focus {
  outline: none;
  box-shadow: var(--sh-sm);
  transform: translate(-1px, -1px);
}

/* BUTTONS */
.btn {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  padding: 12px 18px;
  background: var(--ink);
  color: var(--paper);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  font-family: var(--display);
  font-weight: 800;
  font-size: 14px;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  transition: all 0.12s;
  cursor: pointer;
  text-decoration: none;
  line-height: 1;
}
.btn:hover {
  transform: translate(-2px, -2px);
  box-shadow: var(--sh);
  background: var(--paper);
  color: var(--ink);
}
.btn:active { transform: translate(2px, 2px); box-shadow: 2px 2px 0 var(--ink); }
.btn-violet { background: var(--violet); color: var(--paper); }
.btn-violet:hover { background: var(--violet); color: var(--paper); }
.btn-pink   { background: var(--pink); color: var(--paper); }
.btn-pink:hover { background: var(--pink); color: var(--paper); }
.btn-yellow { background: var(--yellow); color: var(--ink); }
.btn-yellow:hover { background: var(--yellow); color: var(--ink); }
.btn-lime   { background: var(--lime); color: var(--ink); }
.btn-lime:hover { background: var(--lime); color: var(--ink); }
.btn-teal   { background: var(--teal); color: var(--ink); }
.btn-teal:hover { background: var(--teal); color: var(--ink); }
.btn-sm { padding: 8px 12px; font-size: 12px; }
.btn-block { width: 100%; padding: 13px; font-size: 14px; }

/* PROGRESS */
.progress {
  height: 14px;
  border: var(--bd);
  background: var(--bg);
  overflow: hidden;
}
.progress span {
  display: block;
  height: 100%;
  width: 0;
  background: var(--lime);
  transition: width 0.4s cubic-bezier(0.16, 1, 0.3, 1);
}
.progress-violet span { background: var(--violet); }
.progress-pink span   { background: var(--pink); }
.progress-teal span   { background: var(--teal); }
.progress-orange span { background: var(--orange); }

/* STAT BLOCK */
.stat-block {
  background: var(--c, var(--paper));
  border: var(--bd);
  box-shadow: var(--sh-sm);
  padding: 18px;
  display: flex;
  flex-direction: column;
  gap: 4px;
}
.stat-block .stat-value {
  font-family: var(--display);
  font-weight: 800;
  font-size: 2rem;
  line-height: 1;
}
.stat-block .stat-label {
  font-family: var(--mono);
  font-size: 11px;
  font-weight: 500;
  letter-spacing: 0.1em;
  text-transform: uppercase;
  opacity: 0.75;
}

/* SECTION TITLE */
.section-title {
  max-width: 1240px;
  margin: 30px auto 16px;
  padding: 0 26px;
  display: flex;
  align-items: center;
  gap: 14px;
}
.section-title h2 {
  font-family: var(--display);
  font-weight: 800;
  font-size: clamp(1.8rem, 4vw, 2.6rem);
  letter-spacing: -0.02em;
  line-height: 1;
}
.section-title .line { flex: 1; height: 3px; background: var(--ink); }

/* PILLS */
.pill-row {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  max-width: 1240px;
  margin: 0 auto 16px;
  padding: 0 26px;
}
.pill {
  font-family: var(--mono);
  font-size: 12px;
  font-weight: 500;
  padding: 7px 12px;
  background: var(--paper);
  border: 2px solid var(--ink);
  box-shadow: 3px 3px 0 var(--ink);
  transition: transform 0.12s, box-shadow 0.12s;
  cursor: pointer;
  text-transform: lowercase;
}
.pill:hover { transform: translate(-2px, -2px); box-shadow: 5px 5px 0 var(--ink); }
.pill.active { background: var(--ink); color: var(--paper); }

/* SEARCH BAR */
.search-bar {
  max-width: 1240px;
  margin: 0 auto 20px;
  padding: 0 26px;
}
.search-bar input {
  width: 100%;
  font-family: var(--sans);
  font-size: 15px;
  font-weight: 600;
  padding: 14px 16px;
  background: var(--paper);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  color: var(--ink);
}
.search-bar input:focus {
  outline: none;
  box-shadow: var(--sh);
  transform: translate(-2px, -2px);
}
.search-bar input::placeholder { color: var(--ink); opacity: 0.5; }

/* QUEST ROW */
.quest-row {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 14px 16px;
  background: var(--paper);
  border: var(--bd);
  box-shadow: var(--sh-sm);
  margin-bottom: 12px;
  transition: transform 0.12s;
}
.quest-row:hover { transform: translate(-2px, -2px); box-shadow: var(--sh); }
.quest-row.done { background: var(--lime); opacity: 0.85; }
.quest-row input[type="checkbox"] {
  appearance: none;
  width: 26px;
  height: 26px;
  border: var(--bd);
  background: var(--paper);
  cursor: pointer;
  flex-shrink: 0;
  position: relative;
}
.quest-row input[type="checkbox"]:checked::after {
  content: "X";
  position: absolute;
  inset: 0;
  display: grid;
  place-items: center;
  font-family: var(--display);
  font-weight: 800;
  font-size: 16px;
  color: var(--ink);
}
.quest-row .q-title { flex: 1; font-weight: 600; font-size: 14px; }
.quest-row .q-xp {
  font-family: var(--display);
  font-weight: 800;
  background: var(--ink);
  color: var(--paper);
  padding: 4px 10px;
  font-size: 12px;
  white-space: nowrap;
}

/* FOOTER */
.site-footer {
  background: var(--ink);
  color: var(--bg);
  border-top: var(--bd);
  padding: 44px 26px 26px;
  display: grid;
  grid-template-columns: 1fr auto;
  gap: 40px;
  align-items: start;
  margin-top: 40px;
}
.ft-big {
  font-family: var(--display);
  font-weight: 800;
  font-size: clamp(2.5rem, 8vw, 5rem);
  line-height: 0.85;
  letter-spacing: -0.03em;
  color: transparent;
  -webkit-text-stroke: 2px var(--bg);
}
.ft-cols { display: flex; gap: 44px; }
.ft-cols h4 {
  font-family: var(--mono);
  font-size: 11px;
  letter-spacing: 0.1em;
  margin-bottom: 12px;
  color: var(--yellow);
  text-transform: uppercase;
}
.ft-cols a {
  display: block;
  font-size: 14px;
  font-weight: 500;
  margin-bottom: 8px;
  opacity: 0.85;
  transition: opacity 0.2s, transform 0.2s;
}
.ft-cols a:hover { opacity: 1; transform: translateX(3px); }
.ft-note {
  grid-column: 1 / -1;
  font-family: var(--mono);
  font-size: 12px;
  opacity: 0.5;
  border-top: 1.5px solid rgba(255, 255, 255, 0.2);
  padding-top: 18px;
}

/* BOTTOM NAV */
.bottom-nav {
  position: fixed;
  bottom: 0;
  left: 0;
  right: 0;
  display: none;
  justify-content: space-around;
  background: var(--ink);
  border-top: var(--bd);
  padding: 8px 0;
  z-index: 40;
}
.bottom-nav a {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
  padding: 6px 10px;
  font-family: var(--mono);
  font-size: 10px;
  font-weight: 500;
  letter-spacing: 0.05em;
  text-transform: uppercase;
  color: var(--bg);
  opacity: 0.65;
  border: 2px solid transparent;
}
.bottom-nav a.active,
.bottom-nav a:hover {
  opacity: 1;
  border-color: var(--bg);
  background: var(--violet);
  color: var(--paper);
}
.bottom-nav a .nav-icon {
  font-family: var(--display);
  font-weight: 800;
  font-size: 14px;
  letter-spacing: -0.02em;
  line-height: 1;
}

/* UTILITIES */
.muted { opacity: 0.7; }
.mono {
  font-family: var(--mono);
  font-size: 12px;
  letter-spacing: 0.05em;
}
hr { border: none; border-top: var(--bd); margin: 22px 0; }
.text-outline { color: transparent; -webkit-text-stroke: 2px var(--ink); }

/* TOAST */
.toast {
  position: fixed;
  bottom: 26px;
  left: 50%;
  transform: translateX(-50%) translateY(150%) rotate(-2deg);
  background: var(--lime);
  color: var(--ink);
  border: var(--bd);
  box-shadow: var(--sh);
  padding: 13px 22px;
  font-family: var(--display);
  font-weight: 800;
  font-size: 15px;
  letter-spacing: 0.04em;
  text-transform: uppercase;
  z-index: 110;
  transition: transform 0.4s cubic-bezier(0.34, 1.56, 0.64, 1);
}
.toast.show { transform: translateX(-50%) translateY(0) rotate(-2deg); }

/* CONFETTI */
.confetti {
  position: fixed;
  pointer-events: none;
  z-index: 199;
  border: 2px solid var(--ink);
}

/* CONTAINER */
.container {
  max-width: 1240px;
  margin: 0 auto;
  padding: 20px 26px 60px;
}

/* DASHBOARD CARD */
.dash-card {
  background: var(--c, var(--violet));
  border: var(--bd);
  box-shadow: var(--sh);
  padding: 22px;
  color: var(--paper);
}
.dash-card.dark { background: var(--ink); color: var(--bg); }
.dash-card .dash-avatar {
  width: 72px;
  height: 72px;
  background: var(--yellow);
  border: var(--bd);
  display: grid;
  place-items: center;
  font-family: var(--display);
  font-weight: 800;
  font-size: 28px;
  color: var(--ink);
  transform: rotate(-3deg);
  flex-shrink: 0;
}
.dash-card h2 {
  font-family: var(--display);
  font-weight: 800;
  font-size: 2rem;
  line-height: 1;
  letter-spacing: -0.02em;
}

/* EMPTY STATE */
.empty-state {
  text-align: center;
  padding: 70px 20px;
  background: var(--paper);
  border: var(--bd);
  box-shadow: var(--sh);
  margin: 0 auto;
  max-width: 560px;
}
.empty-state .big-mark {
  font-family: var(--display);
  font-weight: 800;
  font-size: 5rem;
  letter-spacing: -0.05em;
  line-height: 1;
  color: var(--ink);
  margin-bottom: 12px;
}
.empty-state h3 {
  font-family: var(--display);
  font-weight: 800;
  font-size: 1.5rem;
  text-transform: uppercase;
  margin-bottom: 8px;
}
.empty-state p { font-size: 14px; opacity: 0.7; margin-bottom: 18px; }

/* ACHIEVEMENT TILE */
.achievement-tile {
  background: var(--c, var(--paper));
  border: var(--bd);
  box-shadow: var(--sh);
  padding: 22px;
  display: flex;
  flex-direction: column;
  gap: 10px;
  transition: transform 0.15s, box-shadow 0.15s;
}
.achievement-tile:hover { transform: translate(-3px, -3px); box-shadow: var(--sh-lg); }
.achievement-tile .ach-mark {
  width: 60px;
  height: 60px;
  border: var(--bd);
  display: grid;
  place-items: center;
  font-family: var(--display);
  font-weight: 800;
  font-size: 24px;
  background: var(--paper);
  color: var(--ink);
  transform: rotate(-3deg);
}
.achievement-tile h3 {
  font-family: var(--display);
  font-weight: 800;
  font-size: 1.2rem;
  line-height: 1.1;
}
.rarity-badge {
  display: inline-block;
  font-family: var(--mono);
  font-size: 10px;
  font-weight: 500;
  letter-spacing: 0.1em;
  padding: 4px 8px;
  border: 2px solid var(--ink);
  background: var(--paper);
  color: var(--ink);
  text-transform: uppercase;
  align-self: flex-start;
  box-shadow: 2px 2px 0 var(--ink);
}
.rarity-badge.common    { background: var(--paper); }
.rarity-badge.uncommon  { background: var(--lime); }
.rarity-badge.rare      { background: var(--teal); }
.rarity-badge.epic      { background: var(--violet); color: var(--paper); }
.rarity-badge.legendary { background: var(--yellow); }

/* RESPONSIVE */
@media (max-width: 1080px) {
  .grid      { grid-template-columns: repeat(3, 1fr); }
  .grid-3    { grid-template-columns: repeat(2, 1fr); }
  .item-wide { grid-column: span 2; }
}
@media (max-width: 860px) {
  .grid      { grid-template-columns: repeat(2, 1fr); }
  .grid-3    { grid-template-columns: 1fr; }
  .grid-2    { grid-template-columns: 1fr; }
  .item-wide { grid-column: span 2; }
  .item-wide .item-media { aspect-ratio: 1/1; }
  .hero      { grid-template-columns: 1fr; }
}
@media (max-width: 720px) {
  .bottom-nav { display: flex; }
  .main-nav   { display: none; }
}
@media (max-width: 560px) {
  .marquee-track { font-size: 11px; }
  .grid {
    grid-template-columns: 1fr;
    padding: 10px 18px 48px;
  }
  .item-wide { grid-column: span 1; }
  .site-header { padding: 12px 18px; }
  .hero { padding: 28px 18px 20px; }
  .site-footer { grid-template-columns: 1fr; gap: 28px; }
  .ft-cols { flex-wrap: wrap; gap: 28px; }
  .section-title,
  .pill-row,
  .search-bar { padding-left: 18px; padding-right: 18px; }
  .container { padding: 16px 18px 100px; }
}
EOF

# --- LAYOUT ---

cat > apps/offline/src/layouts/BaseLayout.astro <<'EOF'
---
import "../styles/global.css";

interface Props {
  title?: string;
}

const { title = "Pramuka Quest" } = Astro.props;

const navItems = [
  { href: "/dashboard", label: "Dashboard" },
  { href: "/sku", label: "SKU" },
  { href: "/skk", label: "SKK" },
  { href: "/saku", label: "Saku" },
  { href: "/quest", label: "Quest" },
  { href: "/achievements", label: "Achievement" },
  { href: "/artikel", label: "Artikel" },
];

const currentPath = Astro.url.pathname;
---

<!doctype html>
<html lang="id">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="theme-color" content="#ece7ff" />
    <link rel="manifest" href="/manifest.webmanifest" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Syne:wght@600;700;800&family=Space+Grotesk:wght@400;500;600;700&family=DM+Mono:wght@400;500&display=swap"
      rel="stylesheet"
    />
    <title>{title}</title>
    <script is:inline>
      (function () {
        try {
          if (localStorage.getItem("pq-theme") === "dark") {
            document.documentElement.setAttribute("data-theme", "dark");
          }
        } catch (e) {}
      })();
    </script>
  </head>
  <body>
    <div class="marquee">
      <div class="marquee-track">
        <span>SELAMAT DATANG DI PRAMUKA QUEST</span>
        <span>BELAJAR SKU &amp; SKK JADI MUDAH</span>
        <span>KUMPULKAN XP DAN RAIH BADGE</span>
        <span>BEKERJA OFFLINE KAPAN SAJA</span>
        <span>SELAMAT DATANG DI PRAMUKA QUEST</span>
        <span>BELAJAR SKU &amp; SKK JADI MUDAH</span>
        <span>KUMPULKAN XP DAN RAIH BADGE</span>
        <span>BEKERJA OFFLINE KAPAN SAJA</span>
      </div>
    </div>

    <header class="site-header">
      <a href="/" class="logo" aria-label="Pramuka Quest">
        <span class="logo-icon">
          <svg viewBox="0 0 512 512" width="22" aria-hidden="true">
            <path d="M127.1 146.5c1.3 7.7 8 13.5 16 13.5h16.5c9.8 0 17.6-8.5 16.3-18-3.8-28.2-16.4-54.2-36.6-74.7-14.4-14.7-23.6-33.3-26.4-53.5C111.8 5.9 105 0 96.8 0H80.4C70.6 0 63 8.5 64.1 18c3.9 31.9 18 61.3 40.6 84.4 12 12.2 19.7 27.5 22.4 44.1zm112 0c1.3 7.7 8 13.5 16 13.5h16.5c9.8 0 17.6-8.5 16.3-18-3.8-28.2-16.4-54.2-36.6-74.7-14.4-14.7-23.6-33.3-26.4-53.5C223.8 5.9 217 0 208.8 0h-16.4c-9.8 0-17.5 8.5-16.3 18 3.9 31.9 18 61.3 40.6 84.4 12 12.2 19.7 27.5 22.4 44.1zM400 192H32c-17.7 0-32 14.3-32 32v192c0 53 43 96 96 96h192c53 0 96-43 96-96h16c61.8 0 112-50.2 112-112s-50.2-112-112-112zm0 160h-16v-96h16c26.5 0 48 21.5 48 48s-21.5 48-48 48z" />
          </svg>
        </span>
        Pramuka Quest
      </a>

      <nav class="main-nav">
        {navItems.map((item) => (
          <a
            href={item.href}
            class={currentPath.startsWith(item.href) && item.href !== "/" ? "active" : ""}
          >
            {item.label}
          </a>
        ))}
      </nav>

      <div class="header-actions">
        <button id="theme-toggle" class="theme-btn" aria-label="Ganti tema">
          THEME
        </button>
        <button class="sync-btn" data-status="online" id="sync-btn" aria-label="Status sinkronisasi">
          <span class="dot"></span>
          <span id="sync-label">ONLINE</span>
        </button>
      </div>
    </header>

    <main>
      <slot />
    </main>

    <footer class="site-footer">
      <div class="ft-big">PRAMUKA<br />QUEST</div>
      <div class="ft-cols">
        <div>
          <h4>BELAJAR</h4>
          <a href="/sku">SKU</a>
          <a href="/skk">SKK</a>
          <a href="/saku">Saku Pramuka</a>
        </div>
        <div>
          <h4>PROGRESS</h4>
          <a href="/dashboard">Dashboard</a>
          <a href="/quest">Quest</a>
          <a href="/achievements">Achievement</a>
        </div>
        <div>
          <h4>LAINNYA</h4>
          <a href="/artikel">Artikel</a>
          <a href="/leaderboard">Leaderboard</a>
          <a href="/profile">Profil</a>
        </div>
      </div>
      <div class="ft-note">
        PRAMUKA QUEST - PLATFORM BELAJAR PRAMUKA BERBASIS GAMIFIKASI - BEKERJA OFFLINE
      </div>
    </footer>

    <nav class="bottom-nav">
      <a href="/" class={currentPath === "/" ? "active" : ""}>
        <span class="nav-icon">HOME</span>
      </a>
      <a href="/sku" class={currentPath.startsWith("/sku") ? "active" : ""}>
        <span class="nav-icon">SKU</span>
      </a>
      <a href="/quest" class={currentPath.startsWith("/quest") ? "active" : ""}>
        <span class="nav-icon">QUEST</span>
      </a>
      <a href="/saku" class={currentPath.startsWith("/saku") ? "active" : ""}>
        <span class="nav-icon">SAKU</span>
      </a>
      <a href="/profile" class={currentPath.startsWith("/profile") ? "active" : ""}>
        <span class="nav-icon">PROFIL</span>
      </a>
    </nav>

    <div class="toast" id="toast"><span id="toast-text">Tersimpan!</span></div>

    <script>
      import { registerSyncStatus } from "../sync/syncStatus";
      registerSyncStatus();

      const themeBtn = document.getElementById("theme-toggle");
      themeBtn?.addEventListener("click", () => {
        const isDark = document.documentElement.getAttribute("data-theme") === "dark";
        if (isDark) {
          document.documentElement.removeAttribute("data-theme");
          localStorage.setItem("pq-theme", "light");
        } else {
          document.documentElement.setAttribute("data-theme", "dark");
          localStorage.setItem("pq-theme", "dark");
        }
      });

      if ("serviceWorker" in navigator) {
        window.addEventListener("load", () => {
          navigator.serviceWorker.register("/sw.js").catch(() => {});
        });
      }

      (window as any).showToast = (msg: string) => {
        const toast = document.getElementById("toast");
        const text = document.getElementById("toast-text");
        if (!toast || !text) return;
        text.textContent = msg;
        toast.classList.add("show");
        setTimeout(() => toast.classList.remove("show"), 2200);
      };
    </script>
  </body>
</html>
EOF

# --- DB & SYNC ---

cat > apps/offline/src/db/pouch.ts <<'EOF'
import PouchDB from "pouchdb-browser";

export const db = new PouchDB("pramuka-quest");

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
  const btn = document.getElementById("sync-btn");
  const label = document.getElementById("sync-label");
  if (!btn || !label) return;

  const update = () => {
    const online = navigator.onLine;
    btn.dataset.status = online ? "online" : "offline";
    label.textContent = online ? "ONLINE" : "OFFLINE";
  };

  window.addEventListener("online", update);
  window.addEventListener("offline", update);
  update();
}
EOF

cat > apps/offline/src/sync/syncEngine.ts <<'EOF'
import { db } from "../db/pouch";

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

# --- PAGES ---

cat > apps/offline/src/pages/index.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Pramuka Quest - Petualangan Belajar Pramuka">
  <section class="hero">
    <div class="hero-main">
      <div class="hero-sticker">BARU</div>
      <h1 class="hero-title">
        BELAJAR<br />
        PRAMUKA<br />
        <span class="outline">SERU.</span>
      </h1>
      <p class="hero-sub">
        Selesaikan SKU &amp; SKK, kumpulkan XP, raih achievement, dan
        jadi Pramuka <b>terampil</b> dengan cara yang menyenangkan.
      </p>
      <div style="margin-top:24px; display:flex; gap:12px; flex-wrap:wrap;">
        <a href="/dashboard" class="btn btn-violet">Mulai Petualangan</a>
        <a href="/sku" class="btn btn-yellow">Pelajari SKU</a>
        <a href="/saku" class="btn btn-yellow">Buka Saku</a>
      </div>
    </div>

    <div class="hero-card">
      <div class="hc-row"><span>STATUS</span><b>AKTIF</b></div>
      <div class="hc-row"><span>LEVEL</span><b>10</b></div>
      <div class="hc-row"><span>ACHIEVEMENT</span><b>15</b></div>
      <div class="hc-row"><span>OFFLINE</span><b>YA</b></div>
      <div class="hc-big">V.1.0</div>
      <div class="hc-cat">Edisi Pramuka Indonesia</div>
    </div>
  </section>

  <div class="section-title">
    <h2>Statistik</h2>
    <span class="line"></span>
  </div>

  <section class="grid">
    <div class="stat-block" style="--c:var(--lime)">
      <div class="stat-value">10</div>
      <div class="stat-label">LEVEL</div>
    </div>
    <div class="stat-block" style="--c:var(--yellow)">
      <div class="stat-value">25+</div>
      <div class="stat-label">ARTIKEL</div>
    </div>
    <div class="stat-block" style="--c:var(--pink)">
      <div class="stat-value">100+</div>
      <div class="stat-label">SAKU REF</div>
    </div>
    <div class="stat-block" style="--c:var(--teal)">
      <div class="stat-value">15</div>
      <div class="stat-label">ACHIEVEMENT</div>
    </div>
  </section>

  <div class="section-title">
    <h2>Fitur Utama</h2>
    <span class="line"></span>
  </div>

  <section class="grid">
    <article class="item" style="--c:var(--yellow)">
      <div class="item-media">
        <figure><div class="icon-lg">SKU</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head"><h3>Sistem SKU</h3></div>
        <p class="description">
          Pelajari Syarat Kecakapan Umum secara terstruktur dengan progress
          bar, checklist, dan validasi pembina.
        </p>
      </div>
    </article>

    <article class="item" style="--c:var(--pink)">
      <div class="item-media">
        <figure><div class="icon-lg">SKK</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head"><h3>SKK &amp; Badge</h3></div>
        <p class="description">
          Kuasai keahlian khusus, raih badge langka, dan tunjukkan
          pencapaianmu kepada teman satu regu.
        </p>
      </div>
    </article>

    <article class="item" style="--c:var(--lime)">
      <div class="item-media">
        <figure><div class="icon-lg">SAKU</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head"><h3>Saku Pramuka</h3></div>
        <p class="description">
          Referensi cepat morse, semaphore, simpul, hingga P3K.
          Bisa dibuka kapan saja tanpa internet.
        </p>
      </div>
    </article>

    <article class="item" style="--c:var(--teal)">
      <div class="item-media">
        <figure><div class="icon-lg">OFF</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head"><h3>Bekerja Offline</h3></div>
        <p class="description">
          Belajar di mana saja. Data disimpan lokal dan tersinkron
          otomatis saat kembali online.
        </p>
      </div>
    </article>
  </section>

  <div class="section-title">
    <h2>Artikel Terbaru</h2>
    <span class="line"></span>
  </div>

  <section class="grid grid-2">
    <a href="/artikel/sejarah-pramuka-dunia" class="item item-wide" style="--c:var(--violet)">
      <div class="item-media">
        <span class="tag tag-new">BARU</span>
        <figure><div class="icon-lg" style="color:var(--paper);">SEJARAH</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head">
          <h3>Sejarah Pramuka Dunia</h3>
          <span class="xp-tag">+10 XP</span>
        </div>
        <p class="description">
          Perjalanan Gerakan Pramuka dari Baden-Powell hingga
          berkembang di Indonesia. 6 menit baca.
        </p>
      </div>
    </a>

    <a href="/artikel/cara-membaca-morse" class="item item-wide" style="--c:var(--yellow)">
      <div class="item-media">
        <span class="tag tag-hot">POPULER</span>
        <figure><div class="icon-lg">MORSE</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head">
          <h3>Cara Membaca Sandi Morse</h3>
          <span class="xp-tag">+10 XP</span>
        </div>
        <p class="description">
          Panduan lengkap morse untuk Penggalang dan Penegak.
          5 menit baca.
        </p>
      </div>
    </a>
  </section>
</BaseLayout>
EOF

cat > apps/offline/src/pages/dashboard.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Dashboard - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Dashboard</h2>
      <span class="line"></span>
    </div>

    <div class="dash-card" style="margin-bottom:22px;">
      <div style="display:flex; align-items:center; gap:18px; flex-wrap:wrap;">
        <div class="dash-avatar">PM</div>
        <div style="flex:1; min-width:200px;">
          <h2>Pramuka Muda</h2>
          <p class="mono" style="opacity:.85; margin-top:6px;">
            PENGGALANG - GUDEP 01.001
          </p>
          <span class="tag" style="position:static; display:inline-block; margin-top:10px; transform:none;">
            LEVEL 8 - PETUALANG
          </span>
        </div>
      </div>

      <div style="margin-top:20px;">
        <div style="display:flex; justify-content:space-between; margin-bottom:6px;">
          <span class="mono">XP</span>
          <span class="mono"><b>2,450 / 3,000</b></span>
        </div>
        <div class="progress"><span style="width:82%;"></span></div>
      </div>
    </div>

    <div class="grid">
      <div class="item" style="--c:var(--yellow)">
        <div class="item-body">
          <div class="item-head"><h3>SKU</h3><span class="price-tag">80%</span></div>
          <div class="progress progress-orange"><span style="width:80%;"></span></div>
          <p class="description">8 dari 10 SKU selesai.</p>
        </div>
      </div>

      <div class="item" style="--c:var(--pink)">
        <div class="item-body">
          <div class="item-head"><h3>SKK</h3><span class="price-tag">60%</span></div>
          <div class="progress progress-pink"><span style="width:60%;"></span></div>
          <p class="description">6 dari 10 SKK dikuasai.</p>
        </div>
      </div>

      <div class="item" style="--c:var(--orange)">
        <div class="item-body">
          <div class="item-head"><h3>Streak</h3><span class="price-tag">12D</span></div>
          <p class="description">Kamu sudah belajar 12 hari berturut-turut.</p>
        </div>
      </div>

      <div class="item" style="--c:var(--teal)">
        <div class="item-body">
          <div class="item-head"><h3>Quest</h3><span class="price-tag">2/4</span></div>
          <div class="progress progress-teal"><span style="width:50%;"></span></div>
          <p class="description">2 dari 4 quest hari ini selesai.</p>
        </div>
      </div>
    </div>

    <div class="section-title" style="padding:0;">
      <h2>Aktivitas</h2>
      <span class="line"></span>
    </div>

    <div class="quest-row">
      <div class="q-title">
        <b>SELESAI</b> - Membaca artikel Sandi Morse
      </div>
      <span class="q-xp">+10 XP</span>
    </div>
    <div class="quest-row">
      <div class="q-title">
        <b>QUEST</b> - Quest harian: Baca 1 artikel
      </div>
      <span class="q-xp">+25 XP</span>
    </div>
    <div class="quest-row">
      <div class="q-title">
        <b>BADGE</b> - Achievement baru: Bookworm
      </div>
    </div>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/sku.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const skuList = [
  { no: 1, title: "Memahami Tri Satya",     desc: "Mengenal janji dan komitmen Pramuka.",       progress: 100, color: "var(--lime)" },
  { no: 2, title: "Memahami Dasa Darma",    desc: "Sepuluh sikap Pramuka sejati.",              progress: 80,  color: "var(--yellow)" },
  { no: 3, title: "Simpul Dasar",           desc: "Simpul hidup, mati, dan pangkal.",           progress: 60,  color: "var(--pink)" },
  { no: 4, title: "Sandi Morse",            desc: "Membaca dan mengirim pesan morse.",          progress: 40,  color: "var(--teal)" },
  { no: 5, title: "Sandi Semaphore",        desc: "Mengirim pesan menggunakan bendera.",        progress: 20,  color: "var(--orange)" },
  { no: 6, title: "Pertolongan Pertama",    desc: "Penanganan luka dan cedera ringan.",         progress: 0,   color: "var(--violet)" },
];
---

<BaseLayout title="SKU - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Syarat Kecakapan Umum</h2>
      <span class="line"></span>
    </div>

    <div class="pill-row" style="padding:0; margin-bottom:20px;">
      <button class="pill">siaga</button>
      <button class="pill active">penggalang</button>
      <button class="pill">penegak</button>
      <button class="pill">pandega</button>
    </div>

    <div class="grid">
      {skuList.map((sku) => (
        <article class="item" style={`--c:${sku.color}`}>
          <div class="item-body">
            <div class="item-head">
              <div>
                <span class="mono" style="opacity:.7; font-size:11px;">
                  SKU #{String(sku.no).padStart(2, "0")}
                </span>
                <h3 style="margin-top:4px;">{sku.title}</h3>
              </div>
              {sku.progress === 100
                ? <span class="tag tag-done" style="position:static; transform:none;">SELESAI</span>
                : <span class="price-tag">{sku.progress}%</span>}
            </div>
            <p class="description">{sku.desc}</p>
            <div class="progress"><span style={`width:${sku.progress}%`}></span></div>
            <div style="display:flex; gap:8px; flex-wrap:wrap; margin-top:8px;">
              <a href="#" class="btn btn-sm">Pelajari</a>
              <a href="#" class="btn btn-sm btn-yellow">Tantangan</a>
            </div>
          </div>
        </article>
      ))}
    </div>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/skk.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const categories = [
  { name: "Kesehatan",          code: "KES", color: "var(--pink)" },
  { name: "Teknologi",          code: "TEK", color: "var(--violet)" },
  { name: "Seni",               code: "SEN", color: "var(--orange)" },
  { name: "Olahraga",           code: "OLA", color: "var(--lime)" },
  { name: "Lingkungan",         code: "LIN", color: "var(--teal)" },
  { name: "Komunikasi",         code: "KOM", color: "var(--yellow)" },
  { name: "Pertanian",          code: "TAN", color: "var(--orange)" },
  { name: "Patriotisme",        code: "PAT", color: "var(--pink)" },
  { name: "Teknik Kepramukaan", code: "TKN", color: "var(--violet)" },
];
---

<BaseLayout title="SKK - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Syarat Kecakapan Khusus</h2>
      <span class="line"></span>
    </div>

    <div class="search-bar" style="padding:0;">
      <input type="search" placeholder="Cari SKK (morse, P3K, renang...)" />
    </div>

    <div class="grid">
      {categories.map((cat) => (
        <a href="#" class="item" style={`--c:${cat.color}`}>
          <div class="item-media">
            <figure><div class="icon-lg">{cat.code}</div></figure>
          </div>
          <div class="item-body">
            <div class="item-head">
              <h3>{cat.name}</h3>
            </div>
            <p class="description">Purwa / Madya / Utama</p>
            <span class="tag" style="position:static; transform:none; align-self:flex-start;">
              LIHAT
            </span>
          </div>
        </a>
      ))}
    </div>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/saku.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const groups = [
  { title: "Kode Kehormatan", code: "KODE", color: "var(--yellow)", items: ["Tri Satya", "Dasa Darma"] },
  { title: "Sandi",           code: "SANDI",color: "var(--violet)", items: ["Morse", "Semaphore", "Sandi Kotak", "Sandi Rumput"] },
  { title: "Teknik",          code: "TEKNIK",color:"var(--lime)",   items: ["Simpul", "Ikatan", "Pioneering"] },
  { title: "P3K",             code: "P3K",  color: "var(--pink)",   items: ["Penanganan Luka", "Cedera Ringan"] },
  { title: "Survival",        code: "SURV", color: "var(--teal)",   items: ["Bivak", "Api Unggun", "Orientasi Medan"] },
  { title: "Perlengkapan",    code: "ALAT", color: "var(--orange)", items: ["Checklist Kemah", "Checklist Hiking"] },
];
---

<BaseLayout title="Saku Pramuka - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Saku Pramuka</h2>
      <span class="line"></span>
    </div>

    <p class="mono" style="opacity:.7; margin-bottom:16px;">
      REFERENSI CEPAT - BEKERJA OFFLINE
    </p>

    <div class="search-bar" style="padding:0;">
      <input type="search" placeholder="Cari cepat (morse, simpul, P3K)" />
    </div>

    <div class="grid">
      {groups.map((g) => (
        <article class="item" style={`--c:${g.color}`}>
          <div class="item-media">
            <figure><div class="icon-lg">{g.code}</div></figure>
          </div>
          <div class="item-body">
            <div class="item-head"><h3>{g.title}</h3></div>
            <ul style="list-style:none; padding:0; margin:0; display:flex; flex-wrap:wrap; gap:6px;">
              {g.items.map((item) => (
                <li>
                  <span class="tag" style="position:static; transform:none;">{item}</span>
                </li>
              ))}
            </ul>
          </div>
        </article>
      ))}
    </div>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/quest.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const daily = [
  { title: "Baca 1 artikel",      xp: 10, done: true  },
  { title: "Pelajari 1 SKU",      xp: 20, done: true  },
  { title: "Jawab 5 soal",        xp: 30, done: false },
  { title: "Pelajari 1 teknik",   xp: 15, done: false },
];
---

<BaseLayout title="Quest - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Quest Hari Ini</h2>
      <span class="line"></span>
    </div>

    <div style="display:flex; flex-direction:column; gap:12px;">
      {daily.map((q) => (
        <label class={`quest-row ${q.done ? "done" : ""}`}>
          <input type="checkbox" checked={q.done} />
          <span class="q-title">{q.title}</span>
          <span class="q-xp">+{q.xp} XP</span>
        </label>
      ))}
    </div>

    <div class="item" style="--c:var(--yellow); margin-top:22px;">
      <div class="item-body">
        <div class="item-head">
          <h3>Daily Completion Bonus</h3>
          <span class="price-tag">+50 XP</span>
        </div>
        <p class="description">
          Selesaikan semua quest hari ini untuk bonus tambahan.
        </p>
      </div>
    </div>

    <div class="section-title" style="padding:0; margin-top:32px;">
      <h2>Quest Mingguan</h2>
      <span class="line"></span>
    </div>

    <div class="item" style="--c:var(--violet); color:var(--paper);">
      <div class="item-body">
        <div class="item-head">
          <h3>Pramuka Minggu Ini</h3>
          <span class="price-tag" style="background:var(--paper); color:var(--ink);">+250 XP</span>
        </div>
        <ul style="padding-left:20px; font-weight:600; line-height:1.9;">
          <li>Membaca 5 artikel</li>
          <li>Menyelesaikan 3 materi</li>
          <li>Menyelesaikan 2 SKU</li>
          <li>Mengikuti 1 quiz</li>
        </ul>
      </div>
    </div>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/achievements.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const achievements = [
  { mark: "FC", name: "First Camp",      rarity: "common",    desc: "Menyelesaikan materi perkemahan pertama.",       color: "var(--paper)" },
  { mark: "KM", name: "Knot Master",     rarity: "rare",      desc: "Menyelesaikan 10 materi tali-temali.",           color: "var(--teal)" },
  { mark: "NV", name: "Navigator",       rarity: "rare",      desc: "Menyelesaikan materi navigasi.",                 color: "var(--teal)" },
  { mark: "SR", name: "Survival Rookie", rarity: "uncommon",  desc: "Menyelesaikan 5 tantangan survival.",            color: "var(--lime)" },
  { mark: "BW", name: "Bookworm",        rarity: "uncommon",  desc: "Membaca 20 artikel.",                            color: "var(--lime)" },
  { mark: "SS", name: "SKU Starter",     rarity: "rare",      desc: "Menyelesaikan 5 SKU.",                           color: "var(--teal)" },
  { mark: "SM", name: "SKU Master",      rarity: "legendary", desc: "Menyelesaikan seluruh SKU yang tersedia.",       color: "var(--yellow)" },
  { mark: "7D", name: "7 Day Streak",    rarity: "rare",      desc: "Belajar 7 hari berturut-turut.",                 color: "var(--orange)" },
];
---

<BaseLayout title="Achievement - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Achievement</h2>
      <span class="line"></span>
    </div>

    <p class="mono" style="opacity:.7; margin-bottom:20px;">
      KUMPULKAN BADGE DARI SETIAP PENCAPAIANMU
    </p>

    <div class="grid">
      {achievements.map((a) => (
        <article class="achievement-tile" style={`--c:${a.color}`}>
          <div class="ach-mark">{a.mark}</div>
          <h3>{a.name}</h3>
          <span class={`rarity-badge ${a.rarity}`}>{a.rarity}</span>
          <p class="description">{a.desc}</p>
        </article>
      ))}
    </div>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/artikel/index.astro <<'EOF'
---
import BaseLayout from "../../layouts/BaseLayout.astro";

const articles = [
  { slug: "sejarah-pramuka-dunia", title: "Sejarah Pramuka Dunia", category: "Sejarah", minutes: 6, xp: 10, color: "var(--violet)", mark: "SEJARAH", tag: "tag-new", tagLabel: "BARU" },
  { slug: "cara-membaca-morse",    title: "Cara Membaca Sandi Morse", category: "Morse", minutes: 5, xp: 10, color: "var(--yellow)", mark: "MORSE", tag: "tag-hot", tagLabel: "POPULER" },
];
---

<BaseLayout title="Artikel - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Artikel</h2>
      <span class="line"></span>
    </div>

    <div class="search-bar" style="padding:0;">
      <input type="search" placeholder="Cari artikel pramuka..." />
    </div>

    <div class="pill-row" style="padding:0; margin-bottom:22px;">
      <button class="pill active">semua</button>
      <button class="pill">sejarah</button>
      <button class="pill">morse</button>
      <button class="pill">p3k</button>
      <button class="pill">survival</button>
      <button class="pill">navigasi</button>
    </div>

    <div class="grid grid-2">
      {articles.map((a) => (
        <a href={`/artikel/${a.slug}`} class="item item-wide" style={`--c:${a.color}`}>
          <div class="item-media">
            <span class={`tag ${a.tag}`}>{a.tagLabel}</span>
            <figure><div class="icon-lg">{a.mark}</div></figure>
          </div>
          <div class="item-body">
            <div class="item-head">
              <h3>{a.title}</h3>
              <span class="xp-tag">+{a.xp} XP</span>
            </div>
            <p class="description">
              Kategori: {a.category} - {a.minutes} menit baca.
            </p>
          </div>
        </a>
      ))}
    </div>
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
  <div class="container">
    <a href="/artikel" class="btn btn-sm btn-yellow" style="margin-bottom:20px;">
      Kembali
    </a>

    <article class="item" style="--c:var(--paper)">
      <div class="item-media" style="aspect-ratio:2/1;">
        <figure><div class="icon-lg">ARTIKEL</div></figure>
      </div>
      <div class="item-body">
        <div class="item-head">
          <h3 style="font-size:2rem;">{title}</h3>
          <span class="xp-tag">+10 XP</span>
        </div>
        <p class="mono" style="opacity:.7;">KAK ADMIN - 6 MENIT BACA</p>
        <hr />
        <p>
          Ini adalah konten artikel contoh. Pada produksi, konten diambil dari
          Supabase dan di-cache di PouchDB untuk dibaca offline.
        </p>
        <p>
          Pramuka Quest menyediakan banyak artikel seputar teknik kepramukaan,
          sejarah, hingga P3K. Semua artikel tersedia offline setelah dibaca
          pertama kali.
        </p>
        <div class="item" style="--c:var(--lime); margin-top:16px;">
          <div class="item-body">
            <p style="margin:0; font-weight:700;">
              ARTIKEL SELESAI DIBACA - <span class="xp-tag">+10 XP</span>
            </p>
          </div>
        </div>
      </div>
    </article>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/profile.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Profil - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Profil</h2>
      <span class="line"></span>
    </div>

    <div class="dash-card" style="background:var(--lime); color:var(--ink); margin-bottom:22px;">
      <div style="display:flex; gap:18px; align-items:center; flex-wrap:wrap;">
        <div class="dash-avatar" style="background:var(--ink); color:var(--paper);">PM</div>
        <div>
          <h2 style="color:var(--ink);">Pramuka Muda</h2>
          <p class="mono" style="opacity:.7; margin-top:4px;">
            @PRAMUKA_MUDA - PENGGALANG - GUDEP 01.001
          </p>
        </div>
      </div>
    </div>

    <div class="grid">
      <div class="stat-block" style="--c:var(--yellow)">
        <div class="stat-value">8</div>
        <div class="stat-label">LEVEL</div>
      </div>
      <div class="stat-block" style="--c:var(--pink)">
        <div class="stat-value">2450</div>
        <div class="stat-label">XP</div>
      </div>
      <div class="stat-block" style="--c:var(--orange)">
        <div class="stat-value">12</div>
        <div class="stat-label">STREAK</div>
      </div>
      <div class="stat-block" style="--c:var(--teal)">
        <div class="stat-value">6</div>
        <div class="stat-label">BADGE</div>
      </div>
    </div>

    <div class="item" style="--c:var(--paper); margin-top:22px;">
      <div class="item-body">
        <h3>Statistik Belajar</h3>
        <div style="display:flex; justify-content:space-between; margin-top:12px;">
          <span class="mono">SKU SELESAI</span>
          <b>8 / 10</b>
        </div>
        <div class="progress" style="margin-top:6px;"><span style="width:80%;"></span></div>

        <div style="display:flex; justify-content:space-between; margin-top:16px;">
          <span class="mono">SKK DIKUASAI</span>
          <b>6 / 10</b>
        </div>
        <div class="progress progress-pink" style="margin-top:6px;"><span style="width:60%;"></span></div>

        <div style="display:flex; justify-content:space-between; margin-top:16px;">
          <span class="mono">ACHIEVEMENT</span>
          <b>6 / 15</b>
        </div>
        <div class="progress progress-teal" style="margin-top:6px;"><span style="width:40%;"></span></div>
      </div>
    </div>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/leaderboard.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";

const entries = [
  { rank: 1, name: "budi_scout",    xp: 3200, color: "var(--yellow)" },
  { rank: 2, name: "siti_pramuka",  xp: 2980, color: "var(--lime)"   },
  { rank: 3, name: "andi_explorer", xp: 2450, color: "var(--orange)" },
  { rank: 4, name: "rara_scout",    xp: 2100, color: "var(--paper)"  },
  { rank: 5, name: "dika_pramuka",  xp: 1900, color: "var(--paper)"  },
];
---

<BaseLayout title="Leaderboard - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Leaderboard</h2>
      <span class="line"></span>
    </div>

    <div class="pill-row" style="padding:0; margin-bottom:22px;">
      <button class="pill active">minggu ini</button>
      <button class="pill">bulan ini</button>
      <button class="pill">achievement</button>
      <button class="pill">sku</button>
      <button class="pill">skk</button>
    </div>

    <div style="display:flex; flex-direction:column; gap:12px;">
      {entries.map((e) => (
        <article class="item" style={`--c:${e.color}`}>
          <div class="item-body" style="flex-direction:row; align-items:center; gap:18px;">
            <div style="font-family:var(--display); font-weight:800; font-size:2rem; line-height:1; min-width:60px;">
              #{e.rank}
            </div>
            <div style="flex:1;">
              <b style="font-size:16px;">{e.name}</b>
            </div>
            <span class="price-tag" style="font-size:1rem;">{e.xp} XP</span>
          </div>
        </article>
      ))}
    </div>
  </div>
</BaseLayout>
EOF

cat > apps/offline/src/pages/bookmarks.astro <<'EOF'
---
import BaseLayout from "../layouts/BaseLayout.astro";
---

<BaseLayout title="Bookmark - Pramuka Quest">
  <div class="container">
    <div class="section-title" style="padding:0;">
      <h2>Bookmark</h2>
      <span class="line"></span>
    </div>

    <div class="empty-state">
      <div class="big-mark">0</div>
      <h3>Belum Ada Materi Tersimpan</h3>
      <p>Jelajahi materi dan simpan yang ingin kamu pelajari nanti.</p>
      <a href="/artikel" class="btn btn-violet">Jelajahi Artikel</a>
    </div>
  </div>
</BaseLayout>
EOF

# ============================================================
# 5. DATABASE
# ============================================================

cat > database/migrations/001_init.sql <<'EOF'
-- Pramuka Quest - Initial Schema

create extension if not exists "pgcrypto";

create table if not exists users (
  id uuid primary key default gen_random_uuid(),
  email text unique not null,
  username text unique not null,
  full_name text,
  avatar_url text,
  role text not null default 'user',
  created_at timestamptz default now()
);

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

create table if not exists saku_items (
  id uuid primary key default gen_random_uuid(),
  category text not null,
  title text not null,
  content text not null,
  tags text[] default '{}'
);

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

create table if not exists evidence (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  target_type text not null,
  target_id uuid not null,
  url text not null,
  note text,
  created_at timestamptz default now()
);

create table if not exists activity_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  action text not null,
  metadata jsonb default '{}',
  created_at timestamptz default now()
);

create table if not exists sync_queue (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  doc_id text not null,
  payload jsonb not null,
  status text not null default 'pending',
  created_at timestamptz default now()
);

create index if not exists idx_articles_slug on articles(slug);
create index if not exists idx_sku_progress_user on sku_progress(user_id);
create index if not exists idx_skk_progress_user on skk_progress(user_id);
create index if not exists idx_xp_user on xp_transactions(user_id);
create index if not exists idx_activity_user on activity_logs(user_id);
EOF

cat > database/migrations/002_rls.sql <<'EOF'
-- Row Level Security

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

create policy "profiles_self_read" on profiles for select using (auth.uid() = user_id);
create policy "profiles_self_write" on profiles for update using (auth.uid() = user_id);
create policy "sku_progress_self" on sku_progress for all using (auth.uid() = user_id);
create policy "skk_progress_self" on skk_progress for all using (auth.uid() = user_id);
create policy "xp_self_read" on xp_transactions for select using (auth.uid() = user_id);
create policy "ach_self_read" on user_achievements for select using (auth.uid() = user_id);
create policy "quests_self" on user_quests for all using (auth.uid() = user_id);
create policy "notif_self" on notifications for all using (auth.uid() = user_id);
create policy "comments_read" on comments for select using (true);
create policy "comments_write" on comments for insert with check (auth.uid() = user_id);
create policy "evidence_self" on evidence for all using (auth.uid() = user_id);
EOF

cat > database/seed/seed.sql <<'EOF'
-- Seed Data Pramuka Quest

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
  ('FIRST_CAMP', 'First Camp', 'Menyelesaikan materi perkemahan pertama.', 'FC', 'common', 20),
  ('KNOT_MASTER', 'Knot Master', 'Menyelesaikan 10 materi tali-temali.', 'KM', 'rare', 50),
  ('NAVIGATOR', 'Navigator', 'Menyelesaikan materi navigasi.', 'NV', 'rare', 50),
  ('SURVIVAL_ROOKIE', 'Survival Rookie', 'Menyelesaikan 5 tantangan survival.', 'SR', 'uncommon', 40),
  ('BOOKWORM', 'Bookworm', 'Membaca 20 artikel.', 'BW', 'uncommon', 40),
  ('SKU_STARTER', 'SKU Starter', 'Menyelesaikan 5 SKU.', 'SS', 'rare', 60),
  ('SKU_MASTER', 'SKU Master', 'Menyelesaikan seluruh SKU.', 'SM', 'legendary', 200),
  ('STREAK_7', '7 Day Streak', 'Belajar 7 hari berturut-turut.', '7D', 'rare', 70),
  ('FAST_LEARNER', 'Fast Learner', 'Menyelesaikan 5 quest dalam satu hari.', 'FL', 'epic', 100),
  ('KNOWLEDGE_SCOUT', 'Knowledge Scout', 'Menyelesaikan 50 materi.', 'KS', 'epic', 120)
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

cat > docs/INSTALL.md <<'EOF'
# Instalasi Pramuka Quest

## Prasyarat
- Node.js >= 18.17
- npm >= 9
- Akun Supabase (untuk mode online)

## Langkah

```bash
npm install
cp .env.example .env
# Edit .env
npm run dev
```

- Offline app: http://localhost:4321
- API server: http://localhost:4000
EOF

cat > docs/API.md <<'EOF'
# API Reference

Base URL: http://localhost:4000/api

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET    | /articles | Daftar artikel |
| GET    | /articles/:slug | Detail artikel |
| GET    | /sku | Daftar SKU |
| GET    | /sku/:id | Detail SKU |
| GET    | /skk | Daftar SKK |
| GET    | /skk/:id | Detail SKK |
| GET    | /saku | Daftar item Saku |
| GET    | /quests | Daftar quest |
| POST   | /quests/:id/complete | Selesaikan quest |
| GET    | /achievements | Daftar achievement |
| GET    | /profile/me | Profil user |
| GET    | /leaderboard | Leaderboard |
| POST   | /quiz/:id/submit | Submit quiz |
| POST   | /sync | Sinkronisasi |
| POST   | /auth/login | Login |
| GET    | /admin/stats | Statistik admin |
EOF

cat > docs/OFFLINE.md <<'EOF'
# Mode Offline

Pramuka Quest menggunakan pendekatan offline-first:

1. Semua data disimpan di PouchDB.
2. UI langsung update saat user melakukan aksi.
3. Perubahan disimpan sebagai local changes.
4. Saat online, sync engine mengirim perubahan ke /api/sync.
5. Service Worker meng-cache halaman & aset statis.

## Indikator
- ONLINE - terhubung
- OFFLINE - tidak ada internet
EOF

cat > docs/DEV.md <<'EOF'
# Development

## Struktur
- apps/offline - Astro PWA offline-first
- server - Express API
- shared - Types & constants
- database - SQL migrations & seeds

## Scripts
```bash
npm run dev          # Offline + server
npm run dev:offline  # Astro saja
npm run dev:server   # Express saja
npm run build        # Build produksi
npm run seed         # Seed data
```

## Konvensi
- Bahasa UI: Indonesia
- Nama variabel/fungsi/API: Inggris
- TypeScript strict mode
- Tanpa emoji di frontend - gunakan SVG atau kode huruf
EOF

cat > docs/DESIGN.md <<'EOF'
# Design System - Neo-Brutalism v2

Terinspirasi dari referensi neo-brutalist shop modern.

## Prinsip
1. Border tebal hitam 3px di semua elemen.
2. Shadow keras tanpa blur (4-9px offset).
3. Warna solid kontras tinggi.
4. Tipografi: Syne (display), Space Grotesk (body), DM Mono (mono).
5. Hover: translate(-2px, -2px) + shadow lebih besar.
6. Aktif: translate(2px, 2px) + shadow lebih kecil.
7. Tanpa emoji di frontend.

## Palette
| Token  | Hex     |
|--------|---------|
| bg     | #ece7ff |
| ink    | #16101f |
| paper  | #ffffff |
| violet | #8b5cf6 |
| pink   | #ff4d97 |
| teal   | #14d6c4 |
| yellow | #ffd633 |
| lime   | #b4e82a |
| orange | #ff7a3d |

## Komponen
- .marquee - banner scrolling atas
- .site-header - header sticky
- .hero - section pembuka
- .grid - grid responsive (4/3/2/1 kolom)
- .item - card universal
- .btn - tombol dengan shadow keras
- .progress - progress bar
- .pill - filter pills
- .tag, .xp-tag, .price-tag - badge rotasi
- .rarity-badge - badge achievement
- .bottom-nav - navigasi mobile
EOF

# ============================================================
# 7. COPY ENV
# ============================================================

cp .env.example .env

# ============================================================
# DONE
# ============================================================

echo ""
echo "Project Pramuka Quest berhasil dibuat!"
echo ""
echo "Struktur:"
find . -maxdepth 3 -type d -not -path '*/node_modules*' | sort | sed 's|^\./||'
echo ""
echo "Langkah selanjutnya:"
echo "  cd ${PROJECT_NAME}"
echo "  npm install"
echo "  npm run dev"
echo ""
echo "Offline app: http://localhost:4321"
echo "API server : http://localhost:4000"
echo ""
echo "Dokumentasi: docs/INSTALL.md, docs/API.md, docs/OFFLINE.md, docs/DEV.md, docs/DESIGN.md"
echo ""
