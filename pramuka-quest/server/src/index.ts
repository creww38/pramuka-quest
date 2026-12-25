import "dotenv/config";
import express from "express";
import cors from "cors";
import helmet from "helmet";
import morgan from "morgan";
import rateLimit from "express-rate-limit";

import { errorHandler } from "./middleware/errorHandler.js";
import { notFound } from "./middleware/notFound.js";
import { jwtSecret } from "./middleware/auth.js";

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

if (!jwtSecret()) {
  console.warn(
    "[peringatan] JWT_SECRET belum diatur atau kurang dari 16 karakter. " +
      "Endpoint login/register akan menolak permintaan sampai env ini diisi. " +
      "Lihat .env.example.",
  );
}

const allowedOrigins = (process.env.CORS_ORIGIN || "http://localhost:4321,http://localhost:5173")
  .split(",")
  .map((o) => o.trim())
  .filter(Boolean);

app.use(helmet());
app.use(
  cors({
    origin(origin, callback) {
      // Permintaan non-browser (curl, aplikasi mobile) tidak membawa Origin.
      if (!origin || allowedOrigins.includes(origin)) return callback(null, true);
      return callback(null, false);
    },
    credentials: true,
  }),
);
app.use(express.json({ limit: "1mb" }));
app.use(morgan("dev"));

app.use(
  "/api",
  rateLimit({
    windowMs: 60_000,
    max: 300,
    standardHeaders: true,
    legacyHeaders: false,
    message: { error: "Terlalu banyak permintaan, coba lagi sebentar lagi" },
  }),
);
app.use(
  "/api/auth",
  rateLimit({
    windowMs: 15 * 60_000,
    max: 30,
    standardHeaders: true,
    legacyHeaders: false,
    message: { error: "Terlalu banyak percobaan login/register, coba lagi nanti" },
  }),
);

app.get("/health", (_req, res) => {
  res.json({ status: "ok", service: "pramuka-quest-api", version: "2.0.0" });
});

app.get("/", (_req, res) => {
  res.json({
    service: "Pramuka Quest API",
    version: "2.0.0",
    endpoints: [
      "GET /health",
      "POST /api/auth/register",
      "POST /api/auth/login",
      "GET /api/auth/me",
      "GET /api/profile/me",
      "PUT /api/profile/me",
      "GET /api/articles?q=&category=",
      "GET /api/articles/:slug",
      "GET /api/sku?golongan=&q=",
      "GET /api/skk?category=&q=",
      "GET /api/saku?category=&q=",
      "GET /api/quests?type=daily|weekly",
      "POST /api/quests/:id/complete (login)",
      "GET /api/quiz/questions?category=&limit=",
      "POST /api/quiz/submit (login)",
      "GET /api/achievements",
      "GET /api/leaderboard?golongan=&limit=",
      "GET /api/sync (login)",
      "POST /api/sync (login)",
      "GET /api/admin/stats (admin)",
    ],
  });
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
  console.log(`Pramuka Quest API berjalan di http://localhost:${PORT}`);
});
