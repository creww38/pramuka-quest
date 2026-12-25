import { Router } from "express";
import { z } from "zod";
import { requireAuth, type AuthedRequest } from "../middleware/auth.js";
import { levelOf, saveStore, touchUser } from "../store.js";

const router = Router();

/* Sinkronisasi progress aplikasi web (offline-first):
   klien mengirim seluruh state lokalnya, server menyimpannya per pengguna
   agar bisa diambil lagi di perangkat lain setelah login. */
const syncSchema = z.object({
  progress: z.record(z.unknown()),
});

router.get("/", requireAuth, (req: AuthedRequest, res) => {
  res.json({
    data: {
      progress: req.user!.progress,
      updatedAt: req.user!.progressUpdatedAt,
      xp: req.user!.xp,
    },
  });
});

router.post("/", requireAuth, (req: AuthedRequest, res, next) => {
  try {
    // Kompatibilitas format lama: { changes: [...] }
    if (Array.isArray(req.body?.changes)) {
      const changes = req.body.changes.slice(0, 500);
      touchUser(req.user!);
      return res.json({
        data: {
          accepted: changes.length,
          results: changes.map((c: { id?: string }) => ({
            id: c?.id ?? null,
            status: "accepted",
            syncedAt: new Date().toISOString(),
          })),
        },
      });
    }

    const { progress } = syncSchema.parse(req.body);
    const serialized = JSON.stringify(progress);
    if (serialized.length > 512_000) {
      return res.status(413).json({ error: "Progress terlalu besar (maksimal 512 KB)" });
    }
    req.user!.progress = progress;
    req.user!.progressUpdatedAt = new Date().toISOString();
    if (typeof progress.xp === "number" && progress.xp >= 0) {
      req.user!.xp = Math.floor(progress.xp);
    }
    const profile = progress.profile as { name?: string; golongan?: string; gudep?: string; regu?: string } | undefined;
    if (profile?.name) req.user!.name = String(profile.name).slice(0, 60);
    if (profile?.gudep !== undefined) req.user!.gudep = String(profile.gudep).slice(0, 20);
    if (profile?.regu !== undefined) req.user!.regu = String(profile.regu).slice(0, 60);
    touchUser(req.user!);
    saveStore();
    const level = levelOf(req.user!.xp);
    res.json({
      data: {
        syncedAt: req.user!.progressUpdatedAt,
        xp: req.user!.xp,
        level: level.level,
        levelName: level.name,
      },
    });
  } catch (err) {
    next(err);
  }
});

export default router;
