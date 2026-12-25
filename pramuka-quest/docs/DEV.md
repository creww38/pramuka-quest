# Development

## Struktur
- apps/offline - Astro PWA offline-first
- server - Express API
- shared - Types & constants
- database - SQL migrations & seeds

## Scripts
```bash
npm run dev          # Offline + server
npm run dev:offline  # Astro saja
npm run dev:server   # Express saja
npm run build        # Build produksi
npm run seed         # Seed data
```

## Konvensi
- Bahasa UI: Indonesia
- Nama variabel/fungsi/API: Inggris
- TypeScript strict mode
- Tanpa emoji di frontend - gunakan SVG atau kode huruf
