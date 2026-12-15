# agent-coding

Kumpulan konfigurasi agent coding (instruksi, skills, command, dan sejenisnya) yang bisa disalin ke project sendiri. Satu repo, **satu branch per tool**, supaya struktur file di root tiap branch sama persis dengan yang diharapkan tool tersebut.

Isinya dibuat agar mudah dipahami orang lain: contoh generik, penjelasan singkat, dan sumber yang bisa dicek.


```
git clone https://github.com/[username]/agent-coding.git
cd agent-coding
git checkout opencode
```

## Claude Code sebagai acuan

Claude Code dipakai sebagai patokan perbandingan. README di tiap branch (selain `claudecode`) berisi bagian "dibandingkan Claude Code": fitur yang sepadan, fitur yang ada di Claude Code tetapi belum ditemukan di tool itu, dan perbedaan pendekatannya.

Tabel perbandingan hanya ada di README branch masing-masing, tidak disalin ke sini, supaya tidak ada dua versi yang bisa saling bertentangan.

## Isi standar tiap branch

Setiap branch mengikuti pola yang sama, disesuaikan dengan konvensi tool-nya:

| Isi | Fungsi |
|---|---|
| `README.md` | Penjelasan branch, cara pakai, dan perbandingan dengan Claude Code |
| File instruksi (`AGENTS.md` atau `CLAUDE.md`) | Template aturan project untuk agent |
| Folder skills | Instruksi yang dimuat agent sesuai kebutuhan |
| Folder command | Prompt tersimpan yang dipanggil dengan `/nama` |

Nama file dan folder berbeda antar tool, dan itulah alasan repo ini dipisah per branch.

## Menambah branch untuk tool baru

1. Buat branch baru dengan nama tool (huruf kecil, tanpa spasi), misalnya `antigravity`.
2. Cari tahu dari dokumentasi resmi di mana tool itu membaca instruksi, skills, dan command.
3. Buat file dan folder sesuai konvensi tool itu, dengan isi generik yang mudah dipahami.
4. Tulis README branch: isi branch, cara pakai, dan perbandingan dengan Claude Code memakai format ✅/⚠️.
5. Tambahkan baris branch baru di tabel di atas.