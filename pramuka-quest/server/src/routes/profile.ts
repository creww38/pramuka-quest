import { Router } from "express";
import { z } from "zod";
import { requireAuth, type AuthedRequest } from "../middleware/auth.js";
import { publicUser, saveStore, touchUser } from "../store.js";

const router = Router();

const updateSchema = z.object({
  name: z.string().trim().min(2).max(60).optional(),
  golongan: z.enum(["siaga", "penggalang", "penegak", "pandega"]).optional(),
  gudep: z.string().trim().max(20).optional(),
  regu: z.string().trim().max(60).optional(),
});

router.get("/me", requireAuth, (req: AuthedRequest, res) => {
  res.json({ data: publicUser(req.user!) });
});

router.put("/me", requireAuth, (req: AuthedRequest, res, next) => {
  try {
    const input = updateSchema.parse(req.body);
    Object.assign(req.user!, input);
    touchUser(req.user!);
    saveStore();
    res.json({ data: publicUser(req.user!) });
  } catch (err) {
    next(err);
  }
});

export default router;
