# Mode Offline

Pramuka Quest adalah aplikasi offline-first:

1. Semua progress (XP, checklist SKU/SKK, artikel dibaca, bookmark, quest,
   quiz, streak, profil, leaderboard regu) tersimpan di perangkat lewat
   localStorage dengan kunci `pramuka-quest-state-v1`.
2. Service worker (`apps/offline/public/sw.js`) menyimpan halaman inti saat
   pertama kali dibuka; halaman lain ikut tersimpan setelah dikunjungi.
3. Navigasi saat offline mengambil halaman dari cache; bila belum pernah
   dibuka, pengguna diarahkan ke halaman `/offline`.
4. Aplikasi bisa di-install sebagai PWA (manifest + ikon 192/512/maskable
   yang dibuat otomatis saat build oleh `scripts/generate-icons.mjs`).
5. Progress bisa diekspor/impor sebagai file JSON dari halaman Profil,
   atau disinkronkan ke API lewat `POST /api/sync` bila pengguna login.

## Indikator koneksi

Tombol status di header menunjukkan `ONLINE` / `OFFLINE` mengikuti
`navigator.onLine`. Semua fitur tetap berfungsi pada kedua keadaan.
