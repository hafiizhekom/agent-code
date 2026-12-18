# agent-coding: branch `opencode`

Konfigurasi agent coding untuk [OpenCode](https://opencode.ai): instruksi, skills, command, dan agent dengan memori persisten yang bisa disalin ke project sendiri.

Ini satu dari beberapa branch di repo `agent-coding`, satu branch per tool. Gambaran semua branch ada di [README branch `main`](https://github.com/[username]/agent-coding/tree/main). Di branch ini, OpenCode dibandingkan dengan **Claude Code sebagai acuan**.

## Cara pakai

**Untuk satu project**: salin `AGENTS.md`, `opencode.json`, folder `.opencode/`, dan folder `.custom-opencode/` ke root project, lalu isi bagian yang bertanda `[...]`. Tiap file contoh berisi komentar singkat yang menjelaskan fungsinya; hapus komentar itu setelah disalin.

Folder `.custom-opencode/` berisi pengaturan tambahan non-bawaan:
- `rule/` — rule tambahan yang didaftarkan lewat field `instructions` di `opencode.json` (pakai pola `*.md`, jadi tambah/hapus file rule tanpa perlu ubah config).
- `agent-memory/<nama-agent>/MEMORY.md` — memori persisten per subagent yang dibaca dan ditulis lewat instruksi di prompt agent terkait (misalnya `bug-tracker.md`). Tambahkan ke `.gitignore` jika tidak ingin di-commit.

**Untuk semua project (pribadi)**: salin ke folder global OpenCode.

| Dari repo ini | Ke |
|---|---|
| `AGENTS.md` | `~/.config/opencode/AGENTS.md` |
| `opencode.json` | `~/.config/opencode/opencode.json` |
| `.opencode/skills/` | `~/.config/opencode/skills/` |
| `.opencode/commands/` | `~/.config/opencode/commands/` |
| `.opencode/agents/` | `~/.config/opencode/agents/` |

OpenCode memuat file global, lalu `AGENTS.md` dari folder kerja naik ke root project. `AGENTS.md` di subfolder dimuat saat agent membaca atau mendaftar isi folder itu, jadi aturan detail per folder bisa ditaruh di sana tanpa harus membuka OpenCode dari subfolder tersebut.

## Cakupan konfigurasi (Global, Project, Local)

Claude Code membagi konfigurasi ke dalam 3 cakupan (*scope*), sedangkan OpenCode hanya memiliki 2 cakupan bawaan (Global dan Project) sehingga level Local perlu diakali:

| Cakupan | Claude Code | Padanan di OpenCode | Status Git & Keterangan |
|---|---|---|---|
| **Global** *(semua project di device)* | `~/.claude/CLAUDE.md`<br>`~/.claude/settings.json`<br>`~/.claude/agents/`, `skills/`, `commands/` | `~/.config/opencode/AGENTS.md`<br>`~/.config/opencode/opencode.json`<br>`~/.config/opencode/agents/`, `skills/`, `commands/` | Tidak masuk repo Git mana pun. Berlaku lintas project di device Anda. |
| **Project / Normal** *(share ke repo/team)* | `CLAUDE.md`<br>`.claude/settings.json`<br>`.claude/agents/`, `skills/`, `commands/` | `AGENTS.md`<br>`opencode.json`<br>`.opencode/agents/`, `skills/`, `commands/` | Di-commit ke Git untuk dibagikan ke tim (kecuali sengaja di-ignore). |
| **Local** *(1 project di device ini saja)* | `CLAUDE.local.md`<br>`.claude/settings.local.json` *(auto-ignore Git)* | **Tidak ada file `.local` resmi bawaan.**<br>• Instruksi: buat file di `.custom-opencode/rule/local.md` (termuat via `instructions` di `opencode.json`).<br>• Config mesin: jalankan dengan env `OPENCODE_CONFIG=./.custom-opencode/opencode.local.json opencode`. | Tidak auto-ignore; tambahkan file `.local` tersebut secara manual ke `.gitignore`. |

## OpenCode dibandingkan Claude Code

Keterangan kolom **Status**:
- ✅ Terverifikasi dari dokumentasi resmi atau tes langsung (dicek 2026-12-15)
- ⚠️ Berdasarkan pengetahuan umum atau sumber non-resmi; cek ulang sebelum diandalkan

Karena Claude Code dijadikan acuan, status ⚠️ tetap dipertahankan untuk sisi Claude Code juga, bukan hanya OpenCode.

**Catatan versi.** Dokumentasi OpenCode punya versi V1 dan V2 yang isinya berbeda, dan perbedaannya memengaruhi hal-hal di bawah:
- V1 membaca `CLAUDE.md` sebagai fallback kalau tidak ada `AGENTS.md`. V2 hanya mengenali `AGENTS.md`.
- Pemuatan `AGENTS.md` di subfolder dijelaskan di dokumentasi V2. Dokumentasi V1 yang dibaca lebih dulu hanya menyebut arah ke atas. Tes langsung (OpenCode dibuka dari root, file `database/AGENTS.md` terbaca) sesuai dengan V2.
- Field `instructions` di `opencode.json`: halaman config utama menyatakan entrinya dimuat bersama `AGENTS.md`, sedangkan halaman preview V2 (v2.opencode.ai) menyebutnya belum dimuat. Uji di versimu: taruh aturan yang mudah dikenali di salah satu file rule dan lihat apakah terpakai. Kalau tidak aktif, tulis path file rule langsung di `AGENTS.md`.
- Format izin dan agent di config berbeda (V1: `permission` berbentuk objek dan bagian `agent`; V2: `permissions` berbentuk daftar berurutan dan bagian `agents`).

Cek versi dengan `opencode --version` dan bandingkan dengan dokumentasi yang sesuai.

### Padanan fitur

| Fitur | OpenCode | Claude Code | Status |
|---|---|---|---|
| File instruksi project | `AGENTS.md` (V1 juga fallback ke `CLAUDE.md`) | `CLAUDE.md`. Dokumentasi resmi menyatakan tidak membaca `AGENTS.md`; sumber non-resmi menyebut versi baru bisa | ✅ OpenCode, ⚠️ `AGENTS.md` di Claude Code |
| File instruksi global | `~/.config/opencode/AGENTS.md` | `~/.claude/CLAUDE.md` | ✅ |
| Instruksi di subfolder | Dimuat saat agent membaca atau mendaftar isi folder itu, sekali per sesi | Dimuat saat Claude membaca file di folder itu | ✅ keduanya |
| Memuat file tambahan | Tulis path file langsung di `AGENTS.md` (misalnya `database/contoh.sql`); agent membacanya saat perlu. Atau field `instructions` di `opencode.json` (file, glob, atau URL) | `@path/file` di dalam `CLAUDE.md` | ✅ path langsung (tes langsung), ✅ `@path`, ⚠️ `instructions` (dokumentasi saling bertentangan) |
| File konfigurasi mesin | `opencode.json`: model, izin, MCP, plugin. Global di `~/.config/opencode/`, project di root | `.claude/settings.json` (izin, model, hooks, env) dan `.mcp.json` (MCP) | ✅ |
| Konfigurasi level organisasi | Config sistem (misalnya `/etc/opencode/opencode.json`) dan `policies` untuk memblokir provider, MCP, skill, atau plugin | Managed settings (misalnya `/etc/claude-code/managed-settings.json`) | ✅ |
| Skills | `.opencode/skills/<nama>/SKILL.md` (V1 juga membaca `.claude/skills/`) | `.claude/skills/<nama>/SKILL.md` | ✅ |
| Slash command | `.opencode/commands/<nama>.md` | Digabung ke skills; `.claude/commands/` masih jalan | ✅ |
| Argumen command/skill | `$ARGUMENTS`, juga `$1`, `$2` | `$ARGUMENTS`, `$0`, `$1`, `$2` | ✅ `$ARGUMENTS`, ⚠️ posisi |
| Sisipkan output shell | `` !`perintah` `` di command | `` !`perintah` `` di skill | ✅ |
| Hooks | Plugin JavaScript/TypeScript di `.opencode/plugins/` | `hooks` di `settings.json` | ✅ |
| Izin tool | `permission` di `opencode.json`, bisa per agent | `permissions` di `settings.json`, plus `allowed-tools` di skill | ✅ skill, ⚠️ detail lain |
| Pilih model per command | Field `model` di frontmatter command | Field `model` di frontmatter skill | ✅ OpenCode, ⚠️ Claude Code |
| Subagent | `.opencode/agents/<nama>.md`. Dipanggil otomatis oleh agent utama berdasarkan `description`, atau manual dengan `@nama` | `.claude/agents/`. Claude mendelegasikan tugas yang cocok dengan `description` | ✅ |
| Riwayat sesi (*resume*) | `opencode -c` (sesi terakhir) atau `opencode -s` / `/sessions` | `claude -c` (sesi terakhir) atau `claude -r` (pilih sesi) | ✅ |

### Ada di Claude Code, belum ditemukan di OpenCode

| Fitur | Penjelasan | Alternatif di OpenCode | Status |
|---|---|---|---|
| `agent-memory` (memori persisten subagent) | Properti `memory: user/project/local` di frontmatter `.claude/agents/*.md` otomatis menyediakan direktori `.claude/agent-memory/<nama>/MEMORY.md` beserta instruksi kelola memori bagi subagent lintas sesi. | Konvensi manual `.custom-opencode/agent-memory/<nama>/MEMORY.md` (contoh ada di branch ini pada agent `bug-tracker`) dengan menulis protokol baca/tulis file di system prompt agent, atau memakai MCP memori/knowledge graph eksternal. | ✅ fitur Claude Code, ✅ workaround file manual |
| Field frontmatter skill yang kaya | `disable-model-invocation`, `argument-hint`, `allowed-tools`. OpenCode hanya mengenali `name`, `description`, `license`. Selain itu, di Claude Code argumen (`$ARGUMENTS`, `$1`, `$2`) bisa dipakai di **keduanya** (skill maupun command), sedangkan di OpenCode argumen **hanya bisa di command**, tidak di skill. | Batasi tool lewat `permission` di `opencode.json` (bisa per agent). Untuk argumen, wajib pakai command dengan `$ARGUMENTS` atau `$1`, `$2`, dst.; `description` command tampil sebagai petunjuk saat mengetik `/`. | ✅ |
| Membatasi skill hanya untuk pemanggilan manual | Di Claude Code, `disable-model-invocation: true` membuat skill hanya jalan kalau diketik `/nama`; Claude tidak memakainya sendiri dari prompt. Di OpenCode skill tidak bisa dibatasi seperti itu: agent melihat daftar skill dan bisa memuatnya otomatis dari prompt biasa. Skill juga tetap bisa dipanggil manual, dengan menyebut namanya di prompt atau lewat command yang menyuruh agent memakai skill itu. | Agar hanya jalan saat dipicu manual, tulis langkahnya langsung di isi command, bukan di skill. Agar agent meminta persetujuan dulu sebelum memuat skill, atur `permission.skill` ke `ask` untuk skill itu. Menolak sepenuhnya (`deny`) kemungkinan juga menutup jalur manual lewat command, karena command memakai tool skill yang sama (kesimpulan, belum diuji). | ✅ perilaku default, ⚠️ `ask` dan `deny` |
| `.claude/rules/` | Folder file aturan Markdown. Tanpa `paths:` di frontmatter, dimuat tiap sesi; dengan `paths:`, hanya saat Claude bekerja dengan file yang cocok dengan pola glob. | Folder `.custom-opencode/rule/` yang didaftarkan lewat `instructions` di `opencode.json` (contoh ada di branch ini). Rule dimuat tiap sesi, jadi tulis cakupannya di dalam file ("Berlaku hanya saat ..."). Cakupan per folder: `AGENTS.md` subfolder. Cakupan per tugas: skill. | ✅ fitur Claude Code, ✅ `AGENTS.md` subfolder, ⚠️ `instructions`, ⚠️ detail `paths:` |
| File pribadi per project | `CLAUDE.local.md` dan `.claude/settings.local.json` (tidak di-commit). | Preferensi pribadi lintas project: `~/.config/opencode/AGENTS.md` dan `opencode.json` global. Khusus satu project: `.custom-opencode/rule/local.md` (di-gitignore) dan env `OPENCODE_CONFIG` (lihat bagian *Cakupan konfigurasi* di atas). | ✅ global, ⚠️ workaround local |
| Output styles | Mengubah gaya jawaban agent. OpenCode hanya punya tema tampilan. | Tulis gaya jawaban di `AGENTS.md` (global untuk semua project). Atau buat agent kustom: isi file agent menjadi system prompt, sehingga bisa dipakai sebagai gaya tertentu (pindah dengan `Tab` jika mode primary). | ✅ system prompt agent, ⚠️ sebagai pengganti output style |
| Plugin marketplace, status line, agent teams | Fitur Claude Code. | Belum dicek. | ⚠️ |

### Perbedaan pendekatan (bukan fitur eksklusif)

- **Skill dan command**: Claude Code menyatukannya, OpenCode memisahkannya. Skill dimuat oleh agent, command dipicu oleh pengguna.
- **Hooks**: Claude Code memakai konfigurasi JSON plus script shell. OpenCode memakai kode plugin, yang juga bisa menambah tool baru.
- **Agent**: OpenCode membedakan primary agent (dipilih pengguna, pindah dengan `Tab`) dan subagent (dipanggil agent utama atau lewat `@nama`). Pada dokumentasi Claude Code yang dibaca, yang dijelaskan hanya subagent yang didelegasikan oleh Claude. ⚠️ untuk sisi Claude Code.
- **Kompatibilitas**: dokumentasi V1 OpenCode membaca `CLAUDE.md` dan `.claude/skills/` sebagai fallback. Untuk V2, fallback `CLAUDE.md` dinyatakan tidak berlaku, jadi gunakan `AGENTS.md`.

Belum ada fitur yang jelas hanya dimiliki OpenCode. Yang berbeda terutama cara strukturnya.

## Sumber

- [OpenCode: Config](https://opencode.ai/docs/config.md)
- [OpenCode: Instructions (V2)](https://opencode.ai/v2/docs/instructions/)
- [OpenCode: Rules](https://opencode.ai/docs/rules/)
- [OpenCode: Skills](https://opencode.ai/docs/skills)
- [OpenCode: Commands](https://opencode.ai/docs/commands.md)
- [OpenCode: Agents](https://opencode.ai/docs/agents.md)
- [OpenCode: Plugins](https://opencode.ai/en/docs/plugins)
- [Claude Code: Memory dan CLAUDE.md](https://code.claude.com/docs/en/claude-md)
- [Claude Code: Memory (termasuk `.claude/rules/`)](https://code.claude.com/docs/en/memory.md)
- [Claude Code: Skills](https://code.claude.com/docs/en/skills)
- [Claude Code: Subagents (termasuk `agent-memory`)](https://code.claude.com/docs/en/sub-agents.md)
- [Claude Code: Hooks](https://code.claude.com/docs/en/hooks-guide)
- [Claude Code: Settings](https://code.claude.com/docs/en/settings)
- [Claude Code: Features overview](https://code.claude.com/docs/en/features-overview)