/* Penyimpanan pengguna API.
   Default: in-memory (cocok untuk pengembangan lokal).
   Isi env DATA_FILE=/path/data.json agar data tersimpan ke file JSON
   dan bertahan setelah server restart. Untuk produksi skala besar,
   ganti modul ini dengan database sungguhan (Postgres/Supabase) -
   antarmuka fungsi di bawah sengaja dibuat sederhana. */
import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname } from "node:path";
import { randomUUID } from "node:crypto";

export type Golongan = "siaga" | "penggalang" | "penegak" | "pandega";
export type Role = "user" | "pembina" | "admin" | "super_admin";

export interface UserRecord {
  id: string;
  email: string;
  passwordHash: string;
  name: string;
  golongan: Golongan;
  gudep: string;
  regu: string;
  role: Role;
  xp: number;
  progress: Record<string, unknown> | null;
  progressUpdatedAt: string | null;
  questClaims: string[];
  quiz: { answered: number; correct: number; sessions: number };
  createdAt: string;
  lastActiveAt: string;
}

const DATA_FILE = process.env.DATA_FILE || "";
const users = new Map<string, UserRecord>();

function loadFromFile() {
  if (!DATA_FILE || !existsSync(DATA_FILE)) return;
  try {
    const parsed = JSON.parse(readFileSync(DATA_FILE, "utf8"));
    for (const user of parsed.users || []) users.set(user.id, user);
    console.log(`[store] ${users.size} pengguna dimuat dari ${DATA_FILE}`);
  } catch (err) {
    console.error("[store] gagal membaca DATA_FILE, mulai dari kosong:", err);
  }
}

export function saveStore() {
  if (!DATA_FILE) return;
  try {
    mkdirSync(dirname(DATA_FILE), { recursive: true });
    writeFileSync(DATA_FILE, JSON.stringify({ users: [...users.values()] }, null, 2));
  } catch (err) {
    console.error("[store] gagal menyimpan DATA_FILE:", err);
  }
}

loadFromFile();
if (!DATA_FILE) {
  console.log("[store] mode in-memory: data hilang saat server restart. Isi DATA_FILE untuk persistensi file.");
}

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
];

export function levelOf(xp: number) {
  let current = LEVELS[0];
  for (const level of LEVELS) if (xp >= level.minXp) current = level;
  return current;
}

export function createUser(input: {
  email: string;
  passwordHash: string;
  name: string;
  golongan: Golongan;
}): UserRecord {
  const now = new Date().toISOString();
  const user: UserRecord = {
    id: randomUUID(),
    email: input.email.toLowerCase(),
    passwordHash: input.passwordHash,
    name: input.name,
    golongan: input.golongan,
    gudep: "",
    regu: "",
    role: "user",
    xp: 0,
    progress: null,
    progressUpdatedAt: null,
    questClaims: [],
    quiz: { answered: 0, correct: 0, sessions: 0 },
    createdAt: now,
    lastActiveAt: now,
  };
  users.set(user.id, user);
  saveStore();
  return user;
}

export function findUserByEmail(email: string) {
  const normalized = email.toLowerCase();
  return [...users.values()].find((u) => u.email === normalized) || null;
}

export function findUserById(id: string) {
  return users.get(id) || null;
}

export function allUsers() {
  return [...users.values()];
}

export function touchUser(user: UserRecord) {
  user.lastActiveAt = new Date().toISOString();
  saveStore();
}

export function publicUser(user: UserRecord) {
  const level = levelOf(user.xp);
  return {
    id: user.id,
    email: user.email,
    name: user.name,
    golongan: user.golongan,
    gudep: user.gudep,
    regu: user.regu,
    role: user.role,
    xp: user.xp,
    level: level.level,
    levelName: level.name,
    createdAt: user.createdAt,
    lastActiveAt: user.lastActiveAt,
  };
}
