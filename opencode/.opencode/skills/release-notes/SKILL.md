<<<<<<<< HEAD:opencode/.opencode/skills/release-notes/SKILL.md
---
name: release-notes
description: Menyusun release notes dari commit sejak tag terakhir, dikelompokkan per kategori dan ditulis dari sudut pandang pengguna. Pakai saat user meminta release notes, changelog, atau ringkasan perubahan untuk rilis.
license: MIT
---

# Release notes

## Alur kerja

1. Kumpulkan data dengan menjalankan `scripts/collect-commits.sh`. Argumen opsional: ref awal dan ref akhir. Tanpa argumen, skrip memakai tag terakhir sampai HEAD.
2. Kelompokkan commit memakai `references/commit-categories.md`. Commit tanpa prefix masuk kategori "Lainnya"; jangan menebak lebih jauh dari judul commit kecuali user meminta.
3. Tentukan saran versi berikutnya dengan aturan di file kategori yang sama.
4. Tulis tiap butir mengikuti `references/writing-style.md`.
5. Isi `templates/release-notes.md` dengan hasilnya, lalu hapus bagian yang kosong. Contoh hasil jadi ada di `examples/sample-output.md`.
6. Tampilkan hasilnya ke user.

## Aturan

- Hanya baca. Jangan membuat tag, commit, atau file di repo kecuali user memintanya.
- Jangan mengarang perubahan yang tidak ada di daftar commit.
- Jika tidak ada commit sejak tag terakhir, laporkan itu dan berhenti.
- Jika ada perubahan yang tidak kompatibel, tampilkan di bagian paling atas.
========
---
name: release-notes
description: Menyusun release notes dari commit sejak tag terakhir, dikelompokkan per kategori dan ditulis dari sudut pandang pengguna. Pakai saat user meminta release notes, changelog, atau ringkasan perubahan untuk rilis.
license: MIT
---

# Release notes

## Alur kerja

1. Kumpulkan data dengan menjalankan `scripts/collect-commits.sh`. Argumen opsional: ref awal dan ref akhir. Tanpa argumen, skrip memakai tag terakhir sampai HEAD.
2. Kelompokkan commit memakai `references/commit-categories.md`. Commit tanpa prefix masuk kategori "Lainnya"; jangan menebak lebih jauh dari judul commit kecuali user meminta.
3. Tentukan saran versi berikutnya dengan aturan di file kategori yang sama.
4. Tulis tiap butir mengikuti `references/writing-style.md`.
5. Isi `templates/release-notes.md` dengan hasilnya, lalu hapus bagian yang kosong. Contoh hasil jadi ada di `examples/sample-output.md`.
6. Tampilkan hasilnya ke user.

## Aturan

- Hanya baca. Jangan membuat tag, commit, atau file di repo kecuali user memintanya.
- Jangan mengarang perubahan yang tidak ada di daftar commit.
- Jika tidak ada commit sejak tag terakhir, laporkan itu dan berhenti.
- Jika ada perubahan yang tidak kompatibel, tampilkan di bagian paling atas.
>>>>>>>> antigravity:antigravity/.agent/skills/release-notes/SKILL.md
