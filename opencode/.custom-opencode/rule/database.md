# Aturan database

Berlaku hanya saat pekerjaan menyentuh SQL, migration, seeder, atau akses database. Abaikan bagian ini untuk pekerjaan lain.

- Query selalu berparameter. Jangan menyusun SQL dengan menggabungkan string dari input pengguna.
- Hindari `SELECT *`. Sebut kolom yang dibutuhkan.
- Jangan mengubah migration yang sudah dijalankan. Buat migration baru.
- Perubahan yang menghapus atau mengubah data harus disertai rencana rollback, dijelaskan di akhir jawaban.
- Jangan menjalankan `DROP`, `TRUNCATE`, atau `DELETE` tanpa `WHERE` tanpa persetujuan eksplisit.
- Nama tabel dan kolom memakai huruf kecil dengan garis bawah (snake_case).