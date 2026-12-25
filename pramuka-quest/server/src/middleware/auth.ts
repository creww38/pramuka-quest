import type { NextFunction, Request, Response } from "express";
import jwt from "jsonwebtoken";
import { findUserById, type UserRecord } from "../store.js";

export interface AuthPayload {
  userId: string;
  role: string;
}

export interface AuthedRequest extends Request {
  auth?: AuthPayload;
  user?: UserRecord;
}

export function jwtSecret(): string | null {
  const secret = process.env.JWT_SECRET || "";
  return secret.length >= 16 ? secret : null;
}

export function signToken(user: UserRecord): string {
  const secret = jwtSecret();
  if (!secret) throw new Error("JWT_SECRET belum diatur (minimal 16 karakter)");
  return jwt.sign({ userId: user.id, role: user.role }, secret, { expiresIn: "7d" });
}

export function requireAuth(req: AuthedRequest, res: Response, next: NextFunction) {
  const secret = jwtSecret();
  if (!secret) {
    return res.status(500).json({ error: "Server belum dikonfigurasi: JWT_SECRET belum diatur" });
  }
  const header = req.headers.authorization;
  if (!header?.startsWith("Bearer ")) {
    return res.status(401).json({ error: "Token tidak ditemukan, silakan login" });
  }
  try {
    const payload = jwt.verify(header.slice(7), secret) as AuthPayload;
    const user = findUserById(payload.userId);
    if (!user) return res.status(401).json({ error: "Pengguna tidak ditemukan" });
    req.auth = payload;
    req.user = user;
    next();
  } catch {
    res.status(401).json({ error: "Token tidak valid atau kedaluwarsa" });
  }
}

export function requireRole(...roles: string[]) {
  return (req: AuthedRequest, res: Response, next: NextFunction) => {
    if (!req.user || !roles.includes(req.user.role)) {
      return res.status(403).json({ error: "Tidak punya izin untuk akses ini" });
    }
    next();
  };
}
