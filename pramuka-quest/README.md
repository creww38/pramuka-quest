# Pramuka Quest

Platform pembelajaran & komunitas Pramuka berbasis gamifikasi.
Konsep: Duolingo + LMS + Wiki Pramuka + Digital Scout Handbook.

Desain Neo-Brutalism original dipertahankan, dengan komponen ala ExpoKit
(bottom sheet, segmented control, switch, dialog, toast, progress, bottom nav
floating) yang diadaptasi ke web seperti di GEMBBIRA. Font: Syne untuk judul,
Space Grotesk untuk isi, DM Mono untuk label.

## Fitur aplikasi web

Semua fitur berfungsi penuh tanpa akun dan tanpa internet setelah halaman
pertama kali dibuka. Progress tersimpan di perangkat (localStorage).

- **Dashboard** — level, XP, streak, ringkasan SKU/SKK/quest, aktivitas terakhir.
- **SKU** — 32 materi untuk Siaga, Penggalang, Penegak, Pandega; filter golongan
  (segmented), pencarian, detail materi di bottom sheet, checklist + XP.
- **SKK** — 12 keahlian khusus Purwa/Madya/Utama dengan filter kategori dan pencarian.
- **Saku Pramuka** — 12 referensi cepat (Tri Satya, Dasa Darma, morse, semaphore,
  simpul, ikatan, P3K, bivak, api, kompas, checklist kemah) yang bisa disimpan.
- **Quest** — quest harian & mingguan yang progressnya otomatis dari aktivitas,
  klaim XP, dan bonus penyelesaian harian.
- **Quiz** — 15 soal per kategori dengan penjelasan jawaban, skor terbaik, bonus sesi sempurna.
- **Artikel** — 8 artikel lengkap yang bisa dicari, difilter, disimpan, dan ditandai selesai.
- **Achievement** — 12 badge dengan progress nyata dari aktivitas pengguna.
- **Leaderboard regu** — papan peringkat lokal; tambahkan anggota regu dan kelola XP mereka.
- **Bookmark** — materi tersimpan dari artikel dan Saku Pramuka.
- **Profil** — nama, golongan, regu, gudep, tema gelap (switch), ekspor/impor/reset progress.
- **PWA** — bisa di-install di layar utama, ikon dan splash mengikuti tema,
  halaman yang pernah dibuka tetap bisa diakses offline.

Catatan: checklist SKU/SKK di aplikasi adalah alat belajar mandiri.
Penilaian dan pengesahan resmi tetap dilakukan pembina di gugus depan.

## Menjalankan

```bash
npm install
cp .env.example .env   # isi JWT_SECRET untuk API
npm run dev
```

- Aplikasi web (Astro): http://localhost:4321
- API server (Express): http://localhost:4000

Hanya aplikasi web saja (tanpa API):

```bash
npm run dev:offline
```

Build produksi aplikasi web:

```bash
npm run build
```

Hasil build ada di `apps/offline/dist` dan bisa di-deploy sebagai situs statis
(misalnya Vercel dengan root directory `pramuka-quest/apps/offline`).

## API

API bersifat opsional untuk aplikasi web (yang offline-first), dan berguna
bila ingin akun, sinkronisasi progress antar perangkat, dan leaderboard bersama.

- Register/login nyata dengan kata sandi ter-hash (bcrypt) dan JWT.
  `JWT_SECRET` wajib diisi (minimal 16 karakter); tidak ada secret bawaan.
- Profil pengguna, sinkronisasi progress, klaim quest anti-dobel per periode,
  quiz yang dinilai di server (kunci jawaban tidak dikirim ke klien),
  leaderboard dari pengguna terdaftar, dan statistik admin dari data nyata.
- Penyimpanan default in-memory; isi `DATA_FILE` di `.env` agar tersimpan ke
  file JSON. Untuk skala besar ganti `server/src/store.ts` dengan database.

Detail endpoint: [`docs/API.md`](docs/API.md).

## Struktur

```
pramuka-quest/
  apps/offline/    # Astro PWA mobile-first (Neo-Brutalism)
    src/data/      # konten: SKU, SKK, Saku, artikel, quiz, quest, achievement
    src/lib/       # logika lokal: XP, streak, quest, quiz, bookmark, sheet/dialog
    scripts/       # pembuat ikon PWA otomatis saat build
  server/          # Express API
    src/data.ts    # konten API + kunci jawaban quiz (server saja)
    src/store.ts   # penyimpanan pengguna
  shared/          # tipe & konstanta bersama
  database/        # migrasi & seed SQL (untuk pengembangan Supabase)
  docs/            # dokumentasi
```
