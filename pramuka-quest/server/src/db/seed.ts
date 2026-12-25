import { ACHIEVEMENTS, ARTICLES, QUESTS, QUIZ, SAKU, SKK, SKU } from "../data.js";

/* Konten API bersifat statis di src/data.ts, jadi seed hanya melaporkan
   jumlah konten yang tersedia - tidak ada data contoh yang ditulis. */
console.log("Konten Pramuka Quest API:");
console.log(`- Artikel: ${ARTICLES.length}`);
console.log(`- SKU: ${SKU.length}`);
console.log(`- SKK: ${SKK.length}`);
console.log(`- Saku: ${SAKU.length}`);
console.log(`- Quest: ${QUESTS.length}`);
console.log(`- Quiz: ${QUIZ.length} soal`);
console.log(`- Achievement: ${ACHIEVEMENTS.length}`);
console.log("Seed selesai (konten statis, tidak ada yang perlu ditulis).");
