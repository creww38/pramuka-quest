# API Reference

Base URL: `http://localhost:4000/api`

Semua respons berbentuk `{ data: ... }` untuk sukses dan `{ error: "..." }`
untuk gagal. Endpoint bertanda **login** membutuhkan header
`Authorization: Bearer <token>` dari register/login.

Syarat server: env `JWT_SECRET` wajib diisi (minimal 16 karakter).
Tanpa itu endpoint auth menolak permintaan. Lihat `.env.example`.

## Auth & Profil

| Method | Endpoint | Keterangan |
| --- | --- | --- |
| POST | `/auth/register` | Daftar: `{ name, email, password, golongan }` → `{ token, user }` |
| POST | `/auth/login` | Login: `{ email, password }` → `{ token, user }` |
| GET | `/auth/me` | **login** — profil pengguna token |
| GET | `/profile/me` | **login** — profil pengguna |
| PUT | `/profile/me` | **login** — ubah `{ name, golongan, gudep, regu }` |

Kata sandi disimpan ter-hash bcrypt. Email duplikat ditolak `409`,
kredensial salah ditolak `401` dengan pesan generik.

## Konten (publik)

| Method | Endpoint | Keterangan |
| --- | --- | --- |
| GET | `/articles?q=&category=` | Daftar artikel, bisa dicari & difilter |
| GET | `/articles/:slug` | Detail artikel |
| GET | `/sku?golongan=&q=` | Daftar SKU (32 materi, 4 golongan) |
| GET | `/sku/:id` | Detail SKU |
| GET | `/skk?category=&q=` | Daftar SKK |
| GET | `/skk/:id` | Detail SKK |
| GET | `/saku?category=&q=` | Referensi Saku Pramuka |
| GET | `/saku/:id` | Detail referensi |
| GET | `/achievements` | Daftar achievement |
| GET | `/quests?type=daily\|weekly` | Daftar quest |

## Quest, Quiz, Leaderboard, Sync

| Method | Endpoint | Keterangan |
| --- | --- | --- |
| POST | `/quests/:id/complete` | **login** — klaim quest; XP sesuai quest, dobel per periode ditolak `409` |
| GET | `/quiz/questions?category=&limit=` | Soal acak **tanpa kunci jawaban** |
| POST | `/quiz/submit` | **login** — `{ answers: [{ id, answer }] }`, dinilai server, XP = benar×5 (+20 bila sempurna) |
| GET | `/leaderboard?golongan=&limit=` | Peringkat pengguna terdaftar berdasarkan XP |
| GET | `/sync` | **login** — ambil progress tersimpan |
| POST | `/sync` | **login** — simpan `{ progress }` dari aplikasi web (maks 512 KB) |
| GET | `/admin/stats` | **admin** — statistik dari data pengguna nyata |
| GET | `/health` | Status server (di luar `/api`) |

## Penyimpanan

Default in-memory: data hilang saat server restart. Isi `DATA_FILE` di `.env`
(mis. `./data.json`) agar pengguna dan progress tersimpan ke file JSON.
Untuk produksi skala besar, ganti `server/src/store.ts` dengan database
(Postgres/Supabase) — antarmuka fungsinya sengaja dibuat sederhana.

CORS hanya mengizinkan origin di env `CORS_ORIGIN` (pisahkan koma).
Rate limit: umum 300/menit per IP, auth 30/15 menit per IP.
