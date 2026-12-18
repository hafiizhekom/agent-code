<<<<<<<< HEAD:opencode/.opencode/skills/release-notes/references/commit-categories.md
# Kategori commit

Pemetaan prefix commit (gaya Conventional Commits) ke bagian release notes dan dampaknya pada versi.

| Prefix | Bagian di release notes | Dampak versi |
|---|---|---|
| `feat` | Fitur baru | minor |
| `fix` | Perbaikan bug | patch |
| `perf` | Peningkatan performa | patch |
| `refactor` | Perapian internal | patch |
| `docs`, `test`, `build`, `ci`, `chore` | Dokumentasi dan pemeliharaan | tidak ada |
| tanpa prefix | Lainnya | patch |

## Perubahan yang tidak kompatibel

Commit dengan tanda seru setelah prefix (contoh `feat!:`) atau yang badannya memuat `BREAKING CHANGE` masuk bagian "Perubahan yang tidak kompatibel" dan menaikkan versi mayor. Daftar commit semacam itu sudah disediakan skrip di bagian `---BREAKING---`, tetapi tanda seru pada judul commit tetap harus dicek dari bagian `---COMMITS---`.

## Menentukan saran versi

Ambil dampak tertinggi dengan urutan mayor, minor, patch. Jika semua commit berdampak "tidak ada", sarankan tidak perlu rilis.

## Scope

Prefix boleh memakai scope, contoh `fix(auth): ...`. Tulis scope di awal butir dengan huruf tebal, misalnya "**auth**: Memperbaiki ...".
========
# Kategori commit

Pemetaan prefix commit (gaya Conventional Commits) ke bagian release notes dan dampaknya pada versi.

| Prefix | Bagian di release notes | Dampak versi |
|---|---|---|
| `feat` | Fitur baru | minor |
| `fix` | Perbaikan bug | patch |
| `perf` | Peningkatan performa | patch |
| `refactor` | Perapian internal | patch |
| `docs`, `test`, `build`, `ci`, `chore` | Dokumentasi dan pemeliharaan | tidak ada |
| tanpa prefix | Lainnya | patch |

## Perubahan yang tidak kompatibel

Commit dengan tanda seru setelah prefix (contoh `feat!:`) atau yang badannya memuat `BREAKING CHANGE` masuk bagian "Perubahan yang tidak kompatibel" dan menaikkan versi mayor. Daftar commit semacam itu sudah disediakan skrip di bagian `---BREAKING---`, tetapi tanda seru pada judul commit tetap harus dicek dari bagian `---COMMITS---`.

## Menentukan saran versi

Ambil dampak tertinggi dengan urutan mayor, minor, patch. Jika semua commit berdampak "tidak ada", sarankan tidak perlu rilis.

## Scope

Prefix boleh memakai scope, contoh `fix(auth): ...`. Tulis scope di awal butir dengan huruf tebal, misalnya "**auth**: Memperbaiki ...".
>>>>>>>> antigravity:antigravity/.agent/skills/release-notes/references/commit-categories.md
