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
