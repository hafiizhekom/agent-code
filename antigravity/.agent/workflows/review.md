---
description: Review perubahan yang belum di-commit mengikuti panduan reviewer read-only
---

Lakukan code review terhadap perubahan yang belum di-commit secara read-only (tanpa mengubah file apa pun).

## Langkah

1. Jalankan `git diff HEAD` dan `git status --short` untuk mengumpulkan seluruh perubahan yang belum di-commit.
2. Baca `.agent/workflows/reviewer.md` lalu terapkan seluruh aturan read-only, daftar pemeriksaan, dan format laporan yang didefinisikan di sana.
3. Jika pengguna menyertakan fokus tambahan bersama perintah `/review`, prioritaskan pemeriksaan pada area tersebut.
