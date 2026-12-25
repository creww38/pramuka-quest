import { Router } from "express";
import bcrypt from "bcryptjs";
import { z } from "zod";
import { requireAuth, signToken, type AuthedRequest } from "../middleware/auth.js";
import { createUser, findUserByEmail, publicUser, touchUser } from "../store.js";

const router = Router();

const registerSchema = z.object({
  name: z.string().trim().min(2, "Nama minimal 2 karakter").max(60),
  email: z.string().trim().toLowerCase().email("Format email tidak valid"),
  password: z.string().min(8, "Kata sandi minimal 8 karakter").max(100),
  golongan: z.enum(["siaga", "penggalang", "penegak", "pandega"]).default("penggalang"),
});

const loginSchema = z.object({
  email: z.string().trim().toLowerCase().email("Format email tidak valid"),
  password: z.string().min(1, "Kata sandi wajib diisi"),
});

router.post("/register", async (req, res, next) => {
  try {
    const input = registerSchema.parse(req.body);
    if (findUserByEmail(input.email)) {
      return res.status(409).json({ error: "Email sudah terdaftar, silakan login" });
    }
    const passwordHash = await bcrypt.hash(input.password, 10);
    const user = createUser({ ...input, passwordHash });
    res.status(201).json({ data: { token: signToken(user), user: publicUser(user) } });
  } catch (err) {
    next(err);
  }
});

router.post("/login", async (req, res, next) => {
  try {
    const input = loginSchema.parse(req.body);
    const user = findUserByEmail(input.email);
    // Pesan generik agar tidak membocorkan email mana yang terdaftar.
    if (!user || !(await bcrypt.compare(input.password, user.passwordHash))) {
      return res.status(401).json({ error: "Email atau kata sandi salah" });
    }
    touchUser(user);
    res.json({ data: { token: signToken(user), user: publicUser(user) } });
  } catch (err) {
    next(err);
  }
});

router.get("/me", requireAuth, (req: AuthedRequest, res) => {
  res.json({ data: publicUser(req.user!) });
});

export default router;
