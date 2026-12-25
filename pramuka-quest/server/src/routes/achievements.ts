import { Router } from "express";

const router = Router();

const ACHIEVEMENTS = [
  { id: "ach1", code: "FIRST_CAMP", name: "First Camp", description: "Menyelesaikan materi perkemahan pertama.", icon: "FC", rarity: "common", xpReward: 20 },
  { id: "ach2", code: "KNOT_MASTER", name: "Knot Master", description: "Menyelesaikan 10 materi tali-temali.", icon: "KM", rarity: "rare", xpReward: 50 },
  { id: "ach3", code: "NAVIGATOR", name: "Navigator", description: "Menyelesaikan materi navigasi.", icon: "NV", rarity: "rare", xpReward: 50 },
  { id: "ach4", code: "SURVIVAL_ROOKIE", name: "Survival Rookie", description: "Menyelesaikan 5 tantangan survival.", icon: "SR", rarity: "uncommon", xpReward: 40 },
  { id: "ach5", code: "BOOKWORM", name: "Bookworm", description: "Membaca 20 artikel.", icon: "BW", rarity: "uncommon", xpReward: 40 },
  { id: "ach6", code: "SKU_STARTER", name: "SKU Starter", description: "Menyelesaikan 5 SKU.", icon: "SS", rarity: "rare", xpReward: 60 },
  { id: "ach7", code: "SKU_MASTER", name: "SKU Master", description: "Menyelesaikan seluruh SKU.", icon: "SM", rarity: "legendary", xpReward: 200 },
  { id: "ach8", code: "STREAK_7", name: "7 Day Streak", description: "Belajar 7 hari berturut-turut.", icon: "7D", rarity: "rare", xpReward: 70 },
  { id: "ach9", code: "FAST_LEARNER", name: "Fast Learner", description: "Menyelesaikan 5 quest dalam satu hari.", icon: "FL", rarity: "epic", xpReward: 100 },
  { id: "ach10", code: "KNOWLEDGE_SCOUT", name: "Knowledge Scout", description: "Menyelesaikan 50 materi.", icon: "KS", rarity: "epic", xpReward: 120 },
];

router.get("/", (_req, res) => {
  res.json({ data: ACHIEVEMENTS });
});

export default router;
