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
