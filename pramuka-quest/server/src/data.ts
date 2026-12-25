/* Konten API Pramuka Quest - selaras dengan konten aplikasi web
   (apps/offline/src/data/content.ts). Kunci jawaban quiz hanya ada
   di server dan tidak pernah dikirim ke klien. */

export const ARTICLES = [
  { slug: "sejarah-pramuka-dunia", title: "Sejarah Pramuka Dunia", category: "Sejarah", minutes: 6, xp: 10, excerpt: "Perjalanan Gerakan Pramuka dari Baden-Powell hingga berkembang di Indonesia." },
  { slug: "cara-membaca-morse", title: "Cara Membaca Sandi Morse", category: "Morse", minutes: 5, xp: 10, excerpt: "Panduan lengkap morse untuk Penggalang dan Penegak." },
  { slug: "tali-temali-untuk-pemula", title: "Tali-Temali untuk Pemula", category: "Teknik", minutes: 5, xp: 10, excerpt: "Empat simpul pertama yang wajib dikuasai sebelum pioneering." },
  { slug: "p3k-dasar-di-perkemahan", title: "P3K Dasar di Perkemahan", category: "P3K", minutes: 6, xp: 10, excerpt: "Luka ringan, keseleo, mimisan, dan kapan harus mencari bantuan medis." },
  { slug: "membaca-kompas-dan-peta", title: "Membaca Kompas dan Peta", category: "Navigasi", minutes: 6, xp: 10, excerpt: "Azimut, back azimut, dan menentukan posisi dengan tanda medan." },
  { slug: "survival-dasar-di-alam", title: "Survival Dasar di Alam", category: "Survival", minutes: 7, xp: 10, excerpt: "Prioritas bertahan hidup: keselamatan, tempat berlindung, air, dan sinyal." },
  { slug: "memimpin-regu-yang-kompak", title: "Memimpin Regu yang Kompak", category: "Kepemimpinan", minutes: 5, xp: 10, excerpt: "Musyawarah, pembagian tugas, dan menyelesaikan beda pendapat di regu." },
  { slug: "mengenal-dasa-darma", title: "Mengenal Dasa Darma", category: "Kode Kehormatan", minutes: 5, xp: 10, excerpt: "Sepuluh sikap hidup Pramuka dan contoh penerapannya sehari-hari." },
];

const SKU_TITLES: Record<string, string[]> = {
  siaga: ["Mengenal Tri Satya Siaga", "Mengenal Dwi Darma", "Salam dan Tanda Pengenal", "Mengenal Lambang Pramuka", "Baris-Berbaris Dasar", "Menjaga Kebersihan Diri", "Mengenal Alam Sekitar", "Bermain dan Bernyanyi Bersama"],
  penggalang: ["Memahami Tri Satya", "Memahami Dasa Darma", "Simpul Dasar", "Sandi Morse", "Sandi Semaphore", "Pertolongan Pertama", "Navigasi Kompas", "Ikatan dan Pioneering", "Perkemahan dan Bivak", "Kepemimpinan Regu"],
  penegak: ["Menghayati Tri Satya dan Dasa Darma", "Manajemen Sangga dan Ambalan", "Pioneering Lanjut", "Navigasi Darat dan Peta", "Survival dan SAR Dasar", "Pengabdian Masyarakat", "Kewirausahaan Pramuka", "Komunikasi dan Jurnalistik"],
  pandega: ["Kepemimpinan Racana", "Manajemen Proyek Pengabdian", "Pembinaan dan Pelatihan", "Penelitian dan Pengembangan", "Kesiapsiagaan Bencana", "Kemandirian dan Karier"],
};

export const SKU = Object.entries(SKU_TITLES).flatMap(([golongan, titles]) =>
  titles.map((title, i) => ({
    id: `sku-${golongan}-${i + 1}`,
    golongan,
    number: i + 1,
    title,
    xpReward: 50,
  })),
);

export const SKK = [
  { id: "skk-p3k", category: "Kesehatan", name: "Pertolongan Pertama", level: "purwa", xpReward: 100 },
  { id: "skk-renang", category: "Olahraga", name: "Renang", level: "purwa", xpReward: 100 },
  { id: "skk-menyanyi", category: "Seni", name: "Menyanyi", level: "purwa", xpReward: 100 },
  { id: "skk-komputer", category: "Teknologi", name: "Pengoperasian Komputer", level: "madya", xpReward: 100 },
  { id: "skk-fotografi", category: "Seni", name: "Fotografi", level: "madya", xpReward: 100 },
  { id: "skk-berkebun", category: "Lingkungan", name: "Berkebun", level: "purwa", xpReward: 100 },
  { id: "skk-navigasi", category: "Teknik Kepramukaan", name: "Navigasi Darat", level: "madya", xpReward: 100 },
  { id: "skk-morse", category: "Komunikasi", name: "Sandi Morse dan Semaphore", level: "madya", xpReward: 100 },
  { id: "skk-jahit", category: "Keterampilan", name: "Menjahit", level: "purwa", xpReward: 100 },
  { id: "skk-masak", category: "Keterampilan", name: "Memasak di Alam", level: "madya", xpReward: 100 },
  { id: "skk-bela-diri", category: "Olahraga", name: "Bela Diri", level: "purwa", xpReward: 100 },
  { id: "skk-lingkungan", category: "Lingkungan", name: "Konservasi Alam", level: "utama", xpReward: 100 },
];

export const SAKU = [
  { id: "saku-tri-satya", category: "Kode Kehormatan", title: "Tri Satya" },
  { id: "saku-dasa-darma", category: "Kode Kehormatan", title: "Dasa Darma" },
  { id: "saku-morse", category: "Sandi", title: "Tabel Morse" },
  { id: "saku-semaphore", category: "Sandi", title: "Semaphore" },
  { id: "saku-simpul", category: "Teknik", title: "Simpul Dasar" },
  { id: "saku-ikatan", category: "Teknik", title: "Ikatan Pioneering" },
  { id: "saku-p3k-luka", category: "P3K", title: "Penanganan Luka Ringan" },
  { id: "saku-p3k-cedera", category: "P3K", title: "Cedera dan Pingsan" },
  { id: "saku-bivak", category: "Survival", title: "Membuat Bivak" },
  { id: "saku-api", category: "Survival", title: "Api Unggun Aman" },
  { id: "saku-kompas", category: "Navigasi", title: "Kompas dan Azimut" },
  { id: "saku-checklist-kemah", category: "Perlengkapan", title: "Checklist Kemah" },
];

export const QUESTS = [
  { id: "quest-daily-artikel", type: "daily", title: "Baca 1 artikel", actionKey: "read_article", targetCount: 1, xpReward: 10 },
  { id: "quest-daily-sku", type: "daily", title: "Selesaikan 1 SKU", actionKey: "complete_sku", targetCount: 1, xpReward: 20 },
  { id: "quest-daily-quiz", type: "daily", title: "Jawab 5 soal quiz", actionKey: "answer_quiz", targetCount: 5, xpReward: 30 },
  { id: "quest-daily-saku", type: "daily", title: "Buka 1 referensi Saku", actionKey: "open_saku", targetCount: 1, xpReward: 15 },
  { id: "quest-weekly-artikel", type: "weekly", title: "Baca 5 artikel", actionKey: "read_article", targetCount: 5, xpReward: 100 },
  { id: "quest-weekly-materi", type: "weekly", title: "Selesaikan 3 materi", actionKey: "complete_material", targetCount: 3, xpReward: 100 },
  { id: "quest-weekly-quiz", type: "weekly", title: "Ikuti 2 sesi quiz", actionKey: "finish_quiz", targetCount: 2, xpReward: 80 },
];

export const ACHIEVEMENTS = [
  { id: "ach-first-step", name: "Langkah Pertama", rarity: "common", description: "Selesaikan materi pertamamu." },
  { id: "ach-sku-starter", name: "SKU Starter", rarity: "uncommon", description: "Selesaikan 5 SKU." },
  { id: "ach-sku-master", name: "SKU Master", rarity: "legendary", description: "Selesaikan 15 SKU." },
  { id: "ach-skk-explorer", name: "Penjelajah SKK", rarity: "rare", description: "Selesaikan 3 SKK." },
  { id: "ach-bookworm", name: "Bookworm", rarity: "uncommon", description: "Baca 5 artikel." },
  { id: "ach-reader", name: "Pembaca Tuntas", rarity: "epic", description: "Baca seluruh artikel yang tersedia." },
  { id: "ach-quiz", name: "Ahli Quiz", rarity: "rare", description: "Jawab 25 soal quiz." },
  { id: "ach-perfect", name: "Sempurna", rarity: "epic", description: "Selesaikan satu sesi quiz tanpa salah." },
  { id: "ach-streak-3", name: "3 Hari Beruntun", rarity: "uncommon", description: "Belajar 3 hari berturut-turut." },
  { id: "ach-streak-7", name: "7 Day Streak", rarity: "rare", description: "Belajar 7 hari berturut-turut." },
  { id: "ach-quest", name: "Pemburu Quest", rarity: "rare", description: "Klaim 10 quest." },
  { id: "ach-xp-1000", name: "Seribu XP", rarity: "epic", description: "Kumpulkan 1.000 XP." },
];

export interface QuizQuestion {
  id: string;
  category: string;
  question: string;
  options: string[];
  answer: number;
  explain: string;
}

export const QUIZ: QuizQuestion[] = [
  { id: "q1", category: "Sejarah", question: "Siapa pendiri Gerakan Pramuka dunia?", options: ["Lord Robert Baden-Powell", "Sri Sultan Hamengkubuwono IX", "Ki Hajar Dewantara", "Lord Kitchener"], answer: 0, explain: "Baden-Powell mengadakan perkemahan percobaan di Pulau Brownsea pada 1907." },
  { id: "q2", category: "Sejarah", question: "Hari Pramuka diperingati setiap tanggal?", options: ["10 November", "14 Agustus", "17 Agustus", "2 Mei"], answer: 1, explain: "Gerakan Pramuka diresmikan pada 14 Agustus 1961." },
  { id: "q3", category: "Kode Kehormatan", question: "Lambang Gerakan Pramuka adalah?", options: ["Bintang", "Tunas kelapa", "Burung garuda", "Padi dan kapas"], answer: 1, explain: "Tunas kelapa melambangkan Pramuka yang berguna dan dapat tumbuh di mana saja." },
  { id: "q4", category: "Kode Kehormatan", question: "Darma pertama Dasa Darma adalah?", options: ["Cinta alam dan kasih sayang sesama manusia", "Disiplin, berani, dan setia", "Takwa kepada Tuhan Yang Maha Esa", "Rela menolong dan tabah"], answer: 2, explain: "Darma pertama: Takwa kepada Tuhan Yang Maha Esa." },
  { id: "q5", category: "Sandi", question: "Sandi morse untuk huruf A adalah?", options: ["-.", ".-", "...", "--"], answer: 1, explain: "A = titik garis (.-)." },
  { id: "q6", category: "Sandi", question: "Sinyal darurat SOS dalam morse adalah?", options: ["... --- ...", "--- ... ---", "..--..", "-.-."], answer: 0, explain: "SOS = tiga titik, tiga garis, tiga titik." },
  { id: "q7", category: "Teknik", question: "Simpul untuk menyambung dua tali yang sama besar adalah?", options: ["Simpul hidup", "Simpul pangkal", "Simpul mati", "Simpul kursi"], answer: 2, explain: "Simpul mati menyambung dua tali sama besar dan tidak mudah lepas." },
  { id: "q8", category: "Teknik", question: "Ikatan untuk dua tongkat bersilangan tegak lurus disebut?", options: ["Ikatan silang", "Ikatan palang", "Ikatan kaki tiga", "Ikatan pangkal"], answer: 1, explain: "Ikatan palang dipakai pada dua tongkat yang bersilangan tegak lurus." },
  { id: "q9", category: "P3K", question: "Langkah pertama menangani luka berdarah adalah?", options: ["Diberi minyak", "Ditekan dengan kasa steril", "Dibiarkan terbuka", "Dibalut kain kotor"], answer: 1, explain: "Tekan luka dengan kasa steril untuk menghentikan perdarahan." },
  { id: "q10", category: "P3K", question: "Posisi yang benar saat mimisan adalah?", options: ["Mendongak ke atas", "Berbaring telentang", "Duduk condong ke depan", "Menunduk sampai ke lantai"], answer: 2, explain: "Duduk condong ke depan dan jepit hidung selama 10 menit." },
  { id: "q11", category: "Navigasi", question: "Azimut arah timur adalah?", options: ["0 derajat", "90 derajat", "180 derajat", "270 derajat"], answer: 1, explain: "Timur berada pada azimut 90 derajat dari utara." },
  { id: "q12", category: "Navigasi", question: "Back azimut dari azimut 60 derajat adalah?", options: ["120 derajat", "180 derajat", "240 derajat", "300 derajat"], answer: 2, explain: "60 + 180 = 240 derajat." },
  { id: "q13", category: "Survival", question: "Prioritas pertama saat tersesat di alam adalah?", options: ["Berlari mencari jalan", "Berhenti, tenang, dan menilai keadaan", "Berteriak terus-menerus", "Memanjat pohon tertinggi"], answer: 1, explain: "Berhenti dan berpikir mencegah kita makin jauh dari jalur." },
  { id: "q14", category: "Kode Kehormatan", question: "Tri Satya bait kedua berbunyi tentang?", options: ["Menepati Dasa Darma", "Menolong sesama hidup dan ikut serta membangun masyarakat", "Menjalankan kewajiban kepada Tuhan", "Berbakti kepada ayah dan ibu"], answer: 1, explain: "Bait kedua Tri Satya tentang menolong sesama dan membangun masyarakat." },
  { id: "q15", category: "Teknik", question: "Bivak adalah?", options: ["Menara pandang", "Tempat berlindung sementara", "Jembatan darurat", "Tandu pertolongan"], answer: 1, explain: "Bivak adalah tempat berlindung sementara, misalnya dari ponco." },
];
