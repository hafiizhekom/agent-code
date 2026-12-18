---
description: Buat unit test untuk file target menggunakan framework test yang ditentukan
---

Buat unit test untuk file target menggunakan framework test yang ditentukan pengguna saat memanggil `/test-case` (misalnya `/test-case src/services/OrderService.ts vitest`).

## Langkah

1. Identifikasi **file target** dan **framework test** dari argumen atau konteks pesan pengguna. Jika salah satu belum disebutkan, cek konfigurasi project untuk framework yang dipakai atau tanyakan dulu kepada pengguna sebelum menulis test.
2. Baca file target beserta aturan testing di `.agent/rules/testing.md`.
3. Buat unit test dengan cakupan berikut:
   - Kasus normal (*happy path*) sesuai fungsi utama di file target.
   - *Edge case* dan input tidak valid.
   - *Error handling* yang relevan.
4. Ikuti konvensi penamaan dan lokasi file test yang sudah ada di project ini, lalu jalankan test-nya untuk memastikan semuanya lulus.
