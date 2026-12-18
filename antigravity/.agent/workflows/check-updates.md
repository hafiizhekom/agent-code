---
description: Cek perubahan terbaru di remote repo tanpa mengubah apa pun
---

Gunakan skill `check-updates` (`.agent/skills/check-updates/SKILL.md`) untuk mengecek perubahan terbaru di remote repo.

## Langkah

1. Cek apakah pengguna menyebutkan nama branch pembanding bersama perintah `/check-updates` atau di dalam pesan percakapan.
2. Jika nama branch disebutkan, gunakan `origin/<branch>` sebagai pembanding.
3. Jika kosong atau tidak disebutkan, gunakan upstream branch saat ini.
4. Ikuti seluruh langkah, aturan read-only, dan format laporan yang ada di `.agent/skills/check-updates/SKILL.md`.
