# Mode Offline

Pramuka Quest menggunakan pendekatan offline-first:

1. Semua data disimpan di PouchDB.
2. UI langsung update saat user melakukan aksi.
3. Perubahan disimpan sebagai local changes.
4. Saat online, sync engine mengirim perubahan ke /api/sync.
5. Service Worker meng-cache halaman & aset statis.

## Indikator
- ONLINE - terhubung
- OFFLINE - tidak ada internet
