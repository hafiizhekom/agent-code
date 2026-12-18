<<<<<<<< HEAD:opencode/database/AGENTS.md
# Aturan folder database/

Berlaku untuk pekerjaan di `database/` (migration, seeder, factory). File ini melengkapi `AGENTS.md` di root, bukan menggantikannya. Aturan umum project tetap mengikuti root.

<!--
PRINSIP AGENTS.md SUBFOLDER (hapus blok ini setelah menyalin):
- Tulis hanya aturan khusus folder ini. Jangan mengulang isi AGENTS.md root.
- Jangan membuat aturan yang bertentangan dengan root; file-file digabung dan konflik tidak diselesaikan otomatis.
- Pendek dan spesifik. Satu layar sudah cukup.
- Contoh di bawah memakai Laravel. Ganti sesuai stack project kamu.
-->

## Migration

- Jangan mengubah migration yang sudah dijalankan di environment mana pun. Buat migration baru.
- Satu migration untuk satu perubahan (satu tabel, atau satu kelompok kolom yang saling terkait).
- Nama file mengikuti format `YYYY_MM_DD_HHMMSS_aksi_tabel`, contoh `2026_12_15_100000_add_status_to_orders_table`.
- Setiap `up()` wajib punya `down()` yang membalikkannya.
- Kolom baru di tabel yang sudah berisi data harus nullable atau punya nilai default.
- Foreign key diberi nama eksplisit dan `onDelete` ditentukan eksplisit.

Bentuk yang diharapkan:

```php
public function up(): void
{
    Schema::table('orders', function (Blueprint $table) {
        $table->string('status', 20)->default('pending');
    });
}

public function down(): void
{
    Schema::table('orders', function (Blueprint $table) {
        $table->dropColumn('status');
    });
}
```

## Seeder dan factory

- Seeder harus aman dijalankan berulang kali: pakai `updateOrCreate`, bukan `create`.
- Data dummy tidak boleh memakai data orang sungguhan.
- `DatabaseSeeder` hanya memanggil seeder yang aman untuk produksi. Seeder khusus development dipisah.

## Perintah

- Jalankan migration: `php artisan migrate`
- Cek status: `php artisan migrate:status`
- Rollback satu langkah: `php artisan migrate:rollback --step=1`

Jangan jalankan tanpa persetujuan eksplisit: `migrate:fresh`, `migrate:reset`, `db:wipe`.

## Sebelum menyatakan selesai

- Jalankan migrate, rollback satu langkah, lalu migrate lagi di database lokal untuk memastikan `down()` bekerja.
- Laporkan perintah yang dijalankan dan hasilnya.
========
---
trigger: glob
globs: "database/**/*"
description: Aturan migration, seeder, dan factory untuk pekerjaan di folder database/.
---

# Aturan folder database/

Berlaku untuk pekerjaan di `database/` (migration, seeder, factory). Aturan ini melengkapi `GEMINI.md` di root, bukan menggantikannya. Aturan umum project tetap mengikuti root.

<!--
PRINSIP RULE GLOB DATABASE (hapus blok ini setelah menyalin):
- Antigravity tidak otomatis memuat file instruksi di subfolder, sehingga aturan folder ini
  ditempatkan di .agent/rules/ dengan trigger: glob agar aktif saat bekerja di database/.
- Tulis hanya aturan khusus folder ini. Jangan mengulang isi GEMINI.md root.
- Jangan membuat aturan yang bertentangan dengan root; file-file digabung dan konflik tidak diselesaikan otomatis.
- Pendek dan spesifik. Satu layar sudah cukup.
- Contoh di bawah memakai Laravel. Ganti sesuai stack project kamu.
-->

## Migration

- Jangan mengubah migration yang sudah dijalankan di environment mana pun. Buat migration baru.
- Satu migration untuk satu perubahan (satu tabel, atau satu kelompok kolom yang saling terkait).
- Nama file mengikuti format `YYYY_MM_DD_HHMMSS_aksi_tabel`, contoh `2026_12_15_100000_add_status_to_orders_table`.
- Setiap `up()` wajib punya `down()` yang membalikkannya.
- Kolom baru di tabel yang sudah berisi data harus nullable atau punya nilai default.
- Foreign key diberi nama eksplisit dan `onDelete` ditentukan eksplisit.

Bentuk yang diharapkan:

```php
public function up(): void
{
    Schema::table('orders', function (Blueprint $table) {
        $table->string('status', 20)->default('pending');
    });
}

public function down(): void
{
    Schema::table('orders', function (Blueprint $table) {
        $table->dropColumn('status');
    });
}
```

## Seeder dan factory

- Seeder harus aman dijalankan berulang kali: pakai `updateOrCreate`, bukan `create`.
- Data dummy tidak boleh memakai data orang sungguhan.
- `DatabaseSeeder` hanya memanggil seeder yang aman untuk produksi. Seeder khusus development dipisah.

## Perintah

- Jalankan migration: `php artisan migrate`
- Cek status: `php artisan migrate:status`
- Rollback satu langkah: `php artisan migrate:rollback --step=1`

Jangan jalankan tanpa persetujuan eksplisit: `migrate:fresh`, `migrate:reset`, `db:wipe`.

## Sebelum menyatakan selesai

- Jalankan migrate, rollback satu langkah, lalu migrate lagi di database lokal untuk memastikan `down()` bekerja.
- Laporkan perintah yang dijalankan dan hasilnya.
>>>>>>>> antigravity:antigravity/.agent/rules/database.md
