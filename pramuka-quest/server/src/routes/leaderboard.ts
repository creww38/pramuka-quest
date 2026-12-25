import { Router } from "express";
import { allUsers, levelOf } from "../store.js";

const router = Router();

/* Leaderboard dari pengguna yang benar-benar terdaftar di API ini.
   Bila belum ada pengguna, hasilnya daftar kosong - bukan data contoh. */
router.get("/", (req, res) => {
  const golongan = String(req.query.golongan || "");
  const limit = Math.min(100, Math.max(1, Number(req.query.limit) || 50));
  const entries = allUsers()
    .filter((u) => !golongan || u.golongan === golongan)
    .sort((a, b) => b.xp - a.xp)
    .slice(0, limit)
    .map((u, i) => {
      const level = levelOf(u.xp);
      return {
        rank: i + 1,
        name: u.name,
        golongan: u.golongan,
        regu: u.regu,
        gudep: u.gudep,
        xp: u.xp,
        level: level.level,
        levelName: level.name,
      };
    });
  res.json({ data: { entries, total: entries.length } });
});

export default router;
