<<<<<<<< HEAD:opencode/.opencode/skills/check-updates/SKILL.md
---
name: check-updates
description: Cek perubahan terbaru di remote repo (commit baru, file yang berubah, risiko konflik) tanpa mengubah working tree. Pakai saat user meminta cek update, cek perubahan di remote, atau menanyakan apakah ada commit baru.
license: MIT
---

# Cek update repo

Laporkan perubahan terbaru di remote tanpa mengubah apa pun di lokal.

## Langkah

1. Jalankan `git fetch --all --prune`.
2. Tentukan pembanding:
   - Jika user menyebut nama branch, pakai `origin/<branch>`.
   - Jika tidak, pakai upstream branch saat ini: `git rev-parse --abbrev-ref --symbolic-full-name @{u}`.
   - Jika upstream tidak ada dan user tidak menyebut branch, laporkan itu dan tanyakan branch pembanding. Jangan menebak.
3. Daftar commit baru di pembanding: `git log HEAD..<pembanding> --oneline --stat`.
4. Jika tidak ada commit baru, laporkan "sudah terbaru" lalu berhenti.
5. Ambil daftar file yang berubah: `git diff --name-only HEAD..<pembanding>`.
6. Bandingkan dengan perubahan lokal lewat `git status --short`. File yang muncul di kedua daftar berisiko konflik.

## Aturan

- Hanya perintah baca: fetch, log, diff, status, rev-parse.
- Jangan menjalankan `git pull`, `git merge`, `git rebase`, `git reset`, `git checkout`, atau `git stash`.

## Format laporan

1. Ringkasan satu baris: jumlah commit baru dan jumlah file yang berubah.
2. Ringkasan per kategori: fitur baru, perbaikan bug, konfigurasi atau dependensi, migrasi database.
3. Daftar commit penting (hash pendek dan judul).
4. Peringatan konflik: file yang berubah di remote dan juga diubah lokal. Kosongkan bagian ini jika tidak ada.
========
---
name: check-updates
description: Cek perubahan terbaru di remote repo (commit baru, file yang berubah, risiko konflik) tanpa mengubah working tree. Pakai saat user meminta cek update, cek perubahan di remote, atau menanyakan apakah ada commit baru.
license: MIT
---

# Cek update repo

Laporkan perubahan terbaru di remote tanpa mengubah apa pun di lokal.

## Langkah

1. Jalankan `git fetch --all --prune`.
2. Tentukan pembanding:
   - Jika user menyebut nama branch, pakai `origin/<branch>`.
   - Jika tidak, pakai upstream branch saat ini: `git rev-parse --abbrev-ref --symbolic-full-name @{u}`.
   - Jika upstream tidak ada dan user tidak menyebut branch, laporkan itu dan tanyakan branch pembanding. Jangan menebak.
3. Daftar commit baru di pembanding: `git log HEAD..<pembanding> --oneline --stat`.
4. Jika tidak ada commit baru, laporkan "sudah terbaru" lalu berhenti.
5. Ambil daftar file yang berubah: `git diff --name-only HEAD..<pembanding>`.
6. Bandingkan dengan perubahan lokal lewat `git status --short`. File yang muncul di kedua daftar berisiko konflik.

## Aturan

- Hanya perintah baca: fetch, log, diff, status, rev-parse.
- Jangan menjalankan `git pull`, `git merge`, `git rebase`, `git reset`, `git checkout`, atau `git stash`.

## Format laporan

1. Ringkasan satu baris: jumlah commit baru dan jumlah file yang berubah.
2. Ringkasan per kategori: fitur baru, perbaikan bug, konfigurasi atau dependensi, migrasi database.
3. Daftar commit penting (hash pendek dan judul).
4. Peringatan konflik: file yang berubah di remote dan juga diubah lokal. Kosongkan bagian ini jika tidak ada.
>>>>>>>> antigravity:antigravity/.agent/skills/check-updates/SKILL.md
