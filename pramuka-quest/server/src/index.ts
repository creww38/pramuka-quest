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
