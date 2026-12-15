Saya ingin menduplikasi struktur dan konsep konfigurasi di repository ini (yang saat ini dikonfigurasi untuk OpenCode) menjadi versi yang disesuaikan sepenuhnya untuk **Google Antigravity** (dengan tetap menjadikan **Claude Code sebagai acuan** perbandingan).

Lakukan langkah-langkah berikut secara menyeluruh:

### 1. Pemetaan & Migrasi Struktur Folder/File
Ubah dan sesuaikan struktur direktori saat ini menjadi struktur resmi Antigravity berikut, sambil mempertahankan isi, makna, dan kualitas instruksi dari file aslinya:

- `AGENTS.md` -> tetap pertahankan atau salin/rename ke `GEMINI.md` di root project (sesuaikan referensi path file di dalamnya agar mengarah ke struktur Antigravity).
- `database/AGENTS.md` -> jadikan aturan folder/glob di `.agent/rules/database.md` (karena Antigravity tidak otomatis memuat `AGENTS.md` di dalam subfolder seperti OpenCode/Claude Code, melainkan memakai `.agent/rules/` dengan mode aktivasi *Glob* / *Model Decision*).
- `.custom-opencode/rule/*.md` (`database.md`, `general.md`, `testing.md`) -> pindahkan ke `.agent/rules/*.md`. Tambahkan YAML frontmatter yang sesuai dengan Antigravity (misalnya `trigger: always_on` untuk `general.md`, atau `trigger: glob` / `trigger: model_decision` untuk `database.md` dan `testing.md`).
- `.opencode/skills/*` (`check-updates/`, `release-notes/`) -> pindahkan ke `.agent/skills/*` dengan mempertahankan struktur `<nama>/SKILL.md` dan menyesuaikan referensi path di dalamnya.
- `.opencode/commands/*` (`check-updates.md`, `review.md`, `test-case.md`) -> pindahkan ke `.agent/workflows/*` (di Antigravity, slash command disebut *Workflows*). Sesuaikan sintaksnya (hapus frontmatter khusus OpenCode seperti `model:` yang tidak didukung Antigravity, dan ubah perintah shell inline menjadi langkah instruksi eksplisit bagi agen).
- `.opencode/agents/*` (`bug-tracker.md`, `reviewer.md`) -> Antigravity tidak punya fitur custom subagent terisolasi seperti `.claude/agents/` atau `.opencode/agents/`. Ubah keduanya menjadi workflow persona di `.agent/workflows/` (misal `bug-tracker.md` dan `reviewer.md`) agar bisa dipanggil manual lewat `/bug-tracker` atau `/reviewer`.
- `.custom-opencode/agent-memory/bug-tracker/` -> ubah menjadi `.custom-antigravity/agent-memory/bug-tracker/MEMORY.md` (pastikan ada file `MEMORY.md` kosong di dalamnya agar ter-track Git), dan perbarui path memori di dalam `.agent/workflows/bug-tracker.md` agar mengarah ke lokasi baru ini.
- `opencode.json` -> hapus dari branch ini karena Antigravity tidak memakai file config JSON per-project di root (MCP dan izin diatur di level global/UI). Pastikan juga folder lama (`.opencode/` dan `.custom-opencode/`) sudah dibersihkan setelah seluruh isinya dimigrasikan.

### 2. Penulisan Ulang `README.md`
Perbarui `README.md` mengikuti gaya penulisan, struktur tabel, dan nada dokumentasi branch sebelumnya, namun sepenuhnya disesuaikan untuk branch `antigravity`:

- **Header & Cara pakai:** Jelaskan cara menyalin `GEMINI.md`, `.agent/`, dan `.custom-antigravity/` untuk satu project, serta tabel pemetaan salin ke folder global `~/.gemini/` (`~/.gemini/GEMINI.md`, `~/.gemini/antigravity/rules/`, `~/.gemini/antigravity/skills/`, `~/.gemini/antigravity/global_workflows/`). Jelaskan fungsi folder `.custom-antigravity/agent-memory/`.
- **Cakupan konfigurasi (Global, Project, Local):** Buat tabel perbandingan 3 tier (Global, Project/Normal, Local) antara Claude Code dan Antigravity, termasuk penjelasan bahwa Antigravity tidak memiliki file `.local` auto-ignore bawaan sehingga rule lokal diakali lewat `.agent/rules/local.md` yang dimasukkan ke `.gitignore`.
- **Padanan fitur (Antigravity vs Claude Code):** Buat tabel padanan untuk instruksi project (`GEMINI.md` / `AGENTS.md`), instruksi global (`~/.gemini/GEMINI.md`), rules modular (`.agent/rules/` dengan 4 mode aktivasi: *Always On*, *Glob*, *Model Decision*, *Manual*), skills (`.agent/skills/`), workflows/slash commands (`.agent/workflows/`), MCP (`~/.gemini/antigravity/mcp_config.json`), dan riwayat sesi (*Agent Manager*).
- **Ada di Claude Code, belum ditemukan di Antigravity:** Dokumentasikan fitur yang absen beserta alternatifnya (atau tandai **Tidak ada alternatif** jika tidak bisa diakali):
  1. Custom Subagents terisolasi (`.claude/agents/`) -> Workaround manual lewat `.agent/workflows/` di tab *Agent Manager*.
  2. `agent-memory` per subagent -> Workaround manual lewat `.custom-antigravity/agent-memory/<nama>/MEMORY.md` atau fitur *Knowledge Items* bawaan Antigravity.
  3. Sisipkan output shell di command (`` !`perintah` ``) -> Workaround lewat instruksi langkah pertama di workflow.
  4. Lifecycle Hooks (`PreToolUse`, `PostToolUse`) -> **Tidak ada alternatif** (hanya instruksi lunak di `.agent/rules/`).
  5. Config izin & keamanan repo (`.claude/settings.json`) -> **Tidak ada alternatif** (diatur di pengaturan global IDE masing-masing developer).
  6. Lock `model` dan `allowed-tools` per skill/command -> **Tidak ada alternatif** (berlaku per sesi percakapan).
  7. Mode CLI Headless / CI-CD (`claude -p`) -> **Tidak ada alternatif** (Antigravity berbasis GUI IDE).
- **Perbedaan pendekatan:** Jelaskan perbedaan arsitektur utama (IDE visual dengan *Agent Manager*, *Artifacts*, dan browser bawaan vs CLI; *Knowledge Items* vs `MEMORY.md`; 4 mode aktivasi `.agent/rules/`).

### 3. Verifikasi Akhir
Setelah semua file dibuat dan dipindahkan:
1. Tampilkan pohon direktori (`tree`) hasil akhir untuk memastikan tidak ada sisa file/folder `.opencode` atau referensi path lama yang tertinggal.
2. Periksa setiap file `.md` di `.agent/` dan `GEMINI.md` untuk memastikan tidak ada broken link atau instruksi yang masih menyebut OpenCode.