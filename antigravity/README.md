# agent-coding: branch `antigravity`

Konfigurasi agent coding untuk [Google Antigravity](https://antigravity.google): instruksi project, rules modular, skills, workflows, dan persona dengan memori persisten yang bisa disalin ke project sendiri.

Ini satu dari beberapa branch di repo `agent-coding`, satu branch per tool. Gambaran semua branch ada di [README branch `main`](https://github.com/[username]/agent-coding/tree/main). Di branch ini, Google Antigravity dibandingkan dengan **Claude Code sebagai acuan**.

## Cara pakai

**Untuk satu project**: salin `GEMINI.md`, folder `.agent/`, dan folder `.custom-antigravity/` ke root project, lalu isi bagian yang bertanda `[...]`. Tiap file contoh berisi komentar singkat yang menjelaskan fungsinya; hapus komentar itu setelah disalin.

Isi folder `.agent/` dan `.custom-antigravity/`:
- `.agent/rules/` — aturan modular yang diaktifkan otomatis atau manual lewat YAML frontmatter `trigger` (`always_on`, `glob`, `model_decision`, `manual`). Di branch ini, aturan database (`database.md` dengan `trigger: glob`) dan aturan testing (`testing.md` dengan `trigger: model_decision`) dipisahkan dari `GEMINI.md`.
- `.agent/skills/` — paket pengetahuan dan skrip yang dimuat agen sesuai kebutuhan tugas.
- `.agent/workflows/` — prompt tersimpan dan persona agen yang dipanggil manual dengan `/nama` (misalnya `/review`, `/check-updates`, `/test-case`, `/bug-tracker`, `/reviewer`).
- `.custom-antigravity/agent-memory/<nama>/MEMORY.md` — folder konvensi non-bawaan untuk memori persisten per workflow persona (contoh pada branch ini: `.agent/workflows/bug-tracker.md`) yang dibaca dan diperbarui lewat instruksi eksplisit di prompt. Tambahkan `.custom-antigravity/` ke `.gitignore` jika catatan memori tidak ingin di-commit ke repository tim.

**Untuk semua project (pribadi)**: salin ke folder global `~/.gemini/`.

| Dari repo ini | Ke |
|---|---|
| `GEMINI.md` | `~/.gemini/GEMINI.md` |
| `.agent/rules/` | `~/.gemini/antigravity/rules/` |
| `.agent/skills/` | `~/.gemini/antigravity/skills/` |
| `.agent/workflows/` | `~/.gemini/antigravity/global_workflows/` |

Antigravity memuat instruksi dan aturan global terlebih dahulu, lalu menggabungkannya dengan `GEMINI.md` (atau `AGENTS.md`) serta `.agent/` di root project/workspace. Karena Antigravity tidak otomatis memuat file instruksi di dalam subfolder seperti `database/AGENTS.md`, aturan khusus folder diletakkan di `.agent/rules/` dengan `trigger: glob` (contoh pada branch ini: `.agent/rules/database.md`).

## Cakupan konfigurasi (Global, Project, Local)

Claude Code membagi konfigurasi ke dalam 3 cakupan (*scope*), sedangkan Antigravity hanya memiliki 2 cakupan bawaan (Global dan Project) tanpa file `.local` auto-ignore bawaan sehingga rule lokal perlu diakali:

| Cakupan | Claude Code | Padanan di Google Antigravity | Status Git & Keterangan |
|---|---|---|---|
| **Global** *(semua project di device)* | `~/.claude/CLAUDE.md`<br>`~/.claude/settings.json`<br>`~/.claude/agents/`, `skills/`, `commands/` | `~/.gemini/GEMINI.md`<br>`~/.gemini/antigravity/mcp_config.json`<br>`~/.gemini/antigravity/rules/`, `skills/`, `global_workflows/`<br>Pengaturan izin & preferensi di UI IDE | Tidak masuk repo Git mana pun. Berlaku lintas project di device Anda. |
| **Project / Normal** *(share ke repo/team)* | `CLAUDE.md`<br>`.claude/settings.json`<br>`.claude/agents/`, `skills/`, `commands/` | `GEMINI.md` (atau `AGENTS.md`)<br>`.agent/rules/`, `.agent/skills/`, `.agent/workflows/` | Di-commit ke Git untuk dibagikan ke tim (kecuali sengaja di-ignore). |
| **Local** *(1 project di device ini saja)* | `CLAUDE.local.md`<br>`.claude/settings.local.json` *(auto-ignore Git)* | **Tidak ada file `.local` resmi bawaan yang auto-ignore.**<br>• Instruksi lokal: buat file `.agent/rules/local.md` (misal dengan `trigger: always_on`) lalu masukkan ke `.gitignore`.<br>• Memori lokal: masukkan `.custom-antigravity/` ke `.gitignore` jika tidak ingin di-commit.<br>• Izin & MCP: diatur di level global IDE masing-masing developer. | Tidak auto-ignore; tambahkan `.agent/rules/local.md` (dan `.custom-antigravity/` bila perlu) secara manual ke `.gitignore`. |

## Google Antigravity dibandingkan Claude Code

Keterangan kolom **Status**:
- ✅ Terverifikasi dari dokumentasi resmi atau tes langsung (dicek 2026-12-15)
- ⚠️ Berdasarkan pengetahuan umum atau sumber non-resmi; cek ulang sebelum diandalkan

Karena Claude Code dijadikan acuan, status ⚠️ tetap dipertahankan untuk sisi Claude Code juga, bukan hanya Antigravity.

### Padanan fitur

| Fitur | Google Antigravity | Claude Code | Status |
|---|---|---|---|
| Instruksi project | `GEMINI.md` (juga mendukung `AGENTS.md` di root workspace) | `CLAUDE.md`. Dokumentasi resmi menyatakan tidak membaca `AGENTS.md`; sumber non-resmi menyebut versi baru bisa | ✅ Antigravity (`GEMINI.md` / `AGENTS.md`), ⚠️ `AGENTS.md` di Claude Code |
| Instruksi global | `~/.gemini/GEMINI.md` (juga mendukung `~/.gemini/AGENTS.md`) | `~/.claude/CLAUDE.md` | ✅ |
| Rules modular & aturan per folder | `.agent/rules/*.md` dengan YAML frontmatter dan 4 mode aktivasi: *Always On* (`trigger: always_on`), *Glob* (`trigger: glob`), *Model Decision* (`trigger: model_decision`), *Manual* (`trigger: manual` via `@nama`). Tidak otomatis memuat `AGENTS.md` / `GEMINI.md` di subfolder | `.claude/rules/` (tanpa `paths:` dimuat tiap sesi; dengan `paths:` berbasis glob), ditambah pemuatan `CLAUDE.md` di subfolder saat file dibaca | ✅ Antigravity (4 mode aktivasi), ⚠️ detail `paths:` Claude Code |
| Skills | `.agent/skills/<nama>/SKILL.md` (global: `~/.gemini/antigravity/skills/`) | `.claude/skills/<nama>/SKILL.md` | ✅ |
| Workflows / Slash commands | `.agent/workflows/<nama>.md` (global: `~/.gemini/antigravity/global_workflows/`), dipicu manual lewat `/nama` | Digabung ke skills; `.claude/commands/` masih jalan | ✅ |
| MCP (Model Context Protocol) | `~/.gemini/antigravity/mcp_config.json` (dikelola di level global / UI IDE) | `.mcp.json` (project) dan `~/.claude.json` (global) | ✅ |
| Riwayat sesi (*resume*) | Panel **Agent Manager** di IDE (daftar percakapan, manajemen workspace/worktree, dan peninjauan *Artifacts*) | `claude -c` (sesi terakhir) atau `claude -r` (pilih sesi) | ✅ |

### Ada di Claude Code, belum ditemukan di Antigravity

| Fitur | Penjelasan | Alternatif di Google Antigravity | Status |
|---|---|---|---|
| Custom Subagents terisolasi (`.claude/agents/`) | Claude mendelegasikan tugas ke subagent terisolasi dengan system prompt, model, dan izin tool sendiri berdasarkan `description`. | Workaround manual lewat workflow persona di `.agent/workflows/` (contoh di branch ini: `bug-tracker.md` dan `reviewer.md`), lalu jalankan pada percakapan terpisah di tab **Agent Manager** agar konteksnya tetap terisolasi. | ✅ fitur Claude Code, ⚠️ workaround manual |
| `agent-memory` per subagent | Properti `memory: user/project/local` di frontmatter `.claude/agents/*.md` otomatis menyediakan direktori `.claude/agent-memory/<nama>/MEMORY.md` beserta protokol kelola memori lintas sesi. | Workaround manual lewat folder `.custom-antigravity/agent-memory/<nama>/MEMORY.md` dengan instruksi baca/tulis eksplisit di prompt workflow (contoh pada `.agent/workflows/bug-tracker.md`), atau memakai fitur **Knowledge Items** bawaan Antigravity untuk menyimpan pengetahuan lintas sesi secara otomatis. | ✅ fitur Claude Code, ⚠️ workaround manual |
| Sisipkan output shell di command (`` !`perintah` ``) | Di Claude Code, sintaks `` !`perintah` `` di dalam skill/command langsung menjalankan perintah shell dan menyisipkan outputnya ke prompt sebelum dikirim ke model. | Workaround lewat instruksi eksplisit pada langkah pertama di dalam workflow agar agen menjalankan perintah shell tersebut terlebih dahulu (contoh di branch ini: langkah pertama `git diff HEAD` pada `.agent/workflows/review.md`). | ✅ fitur Claude Code, ✅ workaround instruksi |
| Lifecycle Hooks (`PreToolUse`, `PostToolUse`) | Menjalankan skrip shell deterministik sebelum atau sesudah tool dipanggil untuk memblokir perintah berbahaya, memvalidasi input, atau menjalankan linter/formatter otomatis. | **Tidak ada alternatif.** Hanya dapat dituliskan sebagai instruksi atau larangan lunak di dalam `.agent/rules/` atau `GEMINI.md`. | ✅ fitur Claude Code, ⚠️ batas pendekatan Antigravity |
| Config izin & keamanan repo (`.claude/settings.json`) | File JSON di level repository untuk menyeragamkan aturan allow/deny tool dan perintah terminal bagi seluruh tim yang meng-clone repo. | **Tidak ada alternatif.** Pengaturan izin tool dan eksekusi terminal diatur di pengaturan global IDE masing-masing developer. | ✅ fitur Claude Code, ⚠️ batas pendekatan Antigravity |
| Lock `model` dan `allowed-tools` per skill/command | Properti frontmatter di skill/command Claude Code untuk mengunci model tertentu atau membatasi daftar tool yang boleh dipakai saat skill/command dijalankan. | **Tidak ada alternatif.** Pemilihan model dan izin tool berlaku per sesi percakapan, tidak bisa dikunci lewat frontmatter skill atau workflow (batasan seperti mode read-only pada `reviewer.md` hanya ditulis sebagai instruksi prompt). | ✅ fitur Claude Code, ⚠️ batas pendekatan Antigravity |
| Mode CLI Headless / CI-CD (`claude -p`) | Menjalankan agen secara non-interaktif lewat terminal (`claude -p "..."`) untuk otomatisasi skrip shell, pre-commit, atau pipeline CI/CD. | **Tidak ada alternatif.** Antigravity berbasis GUI IDE. | ✅ fitur Claude Code, ⚠️ batas pendekatan Antigravity |

### Perbedaan pendekatan

- **IDE visual (*Agent Manager*, *Artifacts*, browser bawaan) vs CLI**: Antigravity dirancang sebagai IDE visual yang berpusat pada **Agent Manager** untuk memantau dan mengelola banyak tugas paralel, **Artifacts** (rencana implementasi, task checklist, diff, dan ringkasan hasil) untuk peninjauan terstruktur oleh pengguna, serta **browser bawaan** untuk pengujian UI dan verifikasi visual. Sebaliknya, Claude Code berpusat pada alur kerja terminal/CLI yang mudah diotomatisasi dan digabungkan dengan skrip shell maupun CI/CD.
- **Knowledge Items vs `MEMORY.md`**: Antigravity menyediakan fitur **Knowledge Items** bawaan di sisi IDE untuk merangkum konteks dan pembelajaran penting lintas sesi secara otomatis, sedangkan Claude Code memakai `CLAUDE.md` serta fitur `agent-memory` berbasis file Markdown di dalam repo. Agar memori investigasi bug tetap eksplisit, portabel, dan dapat dilacak Git di dalam repository, branch ini menambahkan konvensi manual `.custom-antigravity/agent-memory/<nama>/MEMORY.md`.
- **4 mode aktivasi `.agent/rules/`**: Claude Code memisahkan aturan berdasarkan lokasi folder (`CLAUDE.md` di subfolder) dan pola file (`paths:` di `.claude/rules/`). Antigravity tidak otomatis memuat file instruksi di dalam subfolder, sebagai gantinya seluruh aturan modular dipusatkan di `.agent/rules/` dengan 4 mode aktivasi pada YAML frontmatter: `always_on` (selalu aktif), `glob` (aktif saat menyentuh pola file tertentu), `model_decision` (model membaca ringkasan `description` lalu memuat isi rule saat relevan), dan `manual` (aktif hanya saat pengguna menyebutkannya dengan `@nama`).

## Sumber

- [Google Antigravity: Docs](https://antigravity.google/docs)
- [Google Antigravity: Rules](https://antigravity.google/docs/rules)
- [Google Antigravity: Skills](https://antigravity.google/docs/skills)
- [Google Antigravity: MCP](https://antigravity.google/docs/mcp)
- [Claude Code: Memory dan CLAUDE.md](https://code.claude.com/docs/en/claude-md)
- [Claude Code: Memory (termasuk `.claude/rules/`)](https://code.claude.com/docs/en/memory.md)
- [Claude Code: Skills](https://code.claude.com/docs/en/skills)
- [Claude Code: Subagents (termasuk `agent-memory`)](https://code.claude.com/docs/en/sub-agents.md)
- [Claude Code: Hooks](https://code.claude.com/docs/en/hooks-guide)
- [Claude Code: Settings](https://code.claude.com/docs/en/settings)
- [Claude Code: Features overview](https://code.claude.com/docs/en/features-overview)
