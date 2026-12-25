# Design System - Neo-Brutalism v2

Terinspirasi dari referensi neo-brutalist shop modern.

## Prinsip
1. Border tebal hitam 3px di semua elemen.
2. Shadow keras tanpa blur (4-9px offset).
3. Warna solid kontras tinggi.
4. Tipografi: Syne (display), Space Grotesk (body), DM Mono (mono).
5. Hover: translate(-2px, -2px) + shadow lebih besar.
6. Aktif: translate(2px, 2px) + shadow lebih kecil.
7. Tanpa emoji di frontend.

## Palette
| Token  | Hex     |
|--------|---------|
| bg     | #ece7ff |
| ink    | #16101f |
| paper  | #ffffff |
| violet | #8b5cf6 |
| pink   | #ff4d97 |
| teal   | #14d6c4 |
| yellow | #ffd633 |
| lime   | #b4e82a |
| orange | #ff7a3d |

## Komponen
- .marquee - banner scrolling atas
- .site-header - header sticky
- .hero - section pembuka
- .grid - grid responsive (4/3/2/1 kolom)
- .item - card universal
- .btn - tombol dengan shadow keras
- .progress - progress bar
- .pill - filter pills
- .tag, .xp-tag, .price-tag - badge rotasi
- .rarity-badge - badge achievement
- .bottom-nav - navigasi mobile

## Komponen ExpoKit (adaptasi web, sama seperti GEMBBIRA)

ExpoKit asli untuk Expo/React Native, jadi komponennya diadaptasi ke web
dan di-skin ulang dengan Neo-Brutalism di atas:

- `.bottom-nav` floating dengan safe-area untuk navigasi mobile
- `.sheet` bottom sheet untuk detail SKU/SKK/Saku
- `.segmented` segmented control untuk pilihan golongan
- `.switch` switch untuk tema gelap dan pengaturan
- `.dialog` dialog konfirmasi (reset progress, hapus anggota)
- `.toast` toast sukses/info/error untuk XP dan quest
- `.progress`, `.pill`, `.search-bar`, `.xp-chip` chip level/XP di app bar

## Khusus mobile (<= 720px)

- App bar ringkas: logo, chip LV/XP, tombol tema; marquee disembunyikan.
- Konten satu kolom, statistik dashboard dua kolom, tombol aksi selebar kartu.
- Pencarian dan segmented control sticky di bawah app bar.
- Hero ringkas, footer ringkas, bottom nav floating di atas safe-area.
- Target sentuh minimal 44-52px, input 16px agar tidak zoom otomatis di iOS.
- Font tetap Syne (judul), Space Grotesk (isi), DM Mono (label).
