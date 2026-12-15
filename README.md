# agent-coding: branch `opencode`

Konfigurasi agent coding untuk [OpenCode](https://opencode.ai): instruksi, skills, dan command yang bisa disalin ke project sendiri.

Ini satu dari beberapa branch di repo `agent-coding`, satu branch per tool. Gambaran semua branch ada di [README branch `main`](https://github.com/[username]/agent-coding/tree/main). Di branch ini, OpenCode dibandingkan dengan **Claude Code sebagai acuan**.

## Isi branch ini

```
.
├── README.md       Dokumen ini
├── AGENTS.md       Template instruksi untuk agent
└── .opencode/      Akan ditambahkan
    ├── skills/     Skill (instruksi yang dimuat agent sesuai kebutuhan)
    └── commands/   Command (prompt tersimpan, dipanggil dengan /nama)
```

Yang sudah ada sekarang hanya `README.md` dan `AGENTS.md`. Folder `.opencode/` menyusul.

## Cara pakai

**Untuk satu project**: salin `AGENTS.md` dan folder `.opencode/` ke root project, lalu isi bagian yang bertanda `[...]`.

**Untuk semua project (pribadi)**: salin ke folder global OpenCode.

| Dari repo ini | Ke |
|---|---|
| `AGENTS.md` | `~/.config/opencode/AGENTS.md` |
| `.opencode/skills/` | `~/.config/opencode/skills/` |
| `.opencode/commands/` | `~/.config/opencode/commands/` |

OpenCode membaca `AGENTS.md` dari folder kerja ke atas, lalu file global. Jika di sebuah folder tidak ada `AGENTS.md`, ia membaca `CLAUDE.md` sebagai gantinya.

## OpenCode dibandingkan Claude Code

Keterangan kolom **Status**:
- ✅ Terverifikasi dari dokumentasi resmi (dicek 2026-12-15)
- ⚠️ Berdasarkan pengetahuan umum atau sumber non-resmi; cek ulang sebelum diandalkan

Karena Claude Code dijadikan acuan, status ⚠️ tetap dipertahankan untuk sisi Claude Code juga, bukan hanya OpenCode.

Dokumentasi OpenCode punya versi V1 dan V2 yang isinya sedikit berbeda. Pastikan sesuai versi yang kamu pakai.

### Padanan fitur

| Fitur | OpenCode | Claude Code | Status |
|---|---|---|---|
| File instruksi project | `AGENTS.md` (fallback ke `CLAUDE.md`) | `CLAUDE.md` | ✅ |
| File instruksi global | `~/.config/opencode/AGENTS.md` | `~/.claude/CLAUDE.md` | ✅ |
| Memuat file tambahan | Field `instructions` di `opencode.json` (mendukung wildcard) | `@path/file` di dalam `CLAUDE.md` | ✅ OpenCode, ⚠️ Claude Code |
| Skills | `.opencode/skills/<nama>/SKILL.md` (juga membaca `.claude/skills/`) | `.claude/skills/<nama>/SKILL.md` | ✅ |
| Slash command | `.opencode/commands/<nama>.md` | Digabung ke skills; `.claude/commands/` masih jalan | ✅ |
| Argumen command/skill | `$ARGUMENTS`, juga `$1`, `$2` | `$ARGUMENTS`, `$0`, `$1`, `$2` | ✅ `$ARGUMENTS`, ⚠️ posisi |
| Sisipkan output shell | `` !`perintah` `` di command | `` !`perintah` `` di skill | ✅ |
| Hooks | Plugin JavaScript/TypeScript di `.opencode/plugins/` | `hooks` di `settings.json` | ✅ |
| Izin tool | `permission` di `opencode.json`, bisa per agent | `permissions` di `settings.json`, plus `allowed-tools` di skill | ✅ skill, ⚠️ detail lain |
| Pilih model per command | Field `model` di frontmatter command | Field `model` di frontmatter skill | ✅ OpenCode, ⚠️ Claude Code |

### Ada di Claude Code, belum ditemukan di OpenCode

| Fitur | Penjelasan | Status |
|---|---|---|
| Field frontmatter skill yang kaya | `disable-model-invocation`, `argument-hint`, `allowed-tools`. OpenCode hanya mengenali `name`, `description`, `license`. | ✅ |
| Skill hanya manual | Skill yang baru jalan kalau diketik `/nama`. Di OpenCode, agent bisa memuat skill kapan saja; untuk jalur manual buat command yang menyuruh agent memakai skill itu. | ✅ |
| File pribadi per project | `CLAUDE.local.md` dan `.claude/settings.local.json` (tidak di-commit). Padanan di OpenCode belum ditemukan. | ✅ Claude Code, ⚠️ OpenCode |
| Output styles | Mengubah gaya jawaban agent. OpenCode hanya punya tema tampilan. | ⚠️ |
| Muat `CLAUDE.md` subfolder saat dibutuhkan | `CLAUDE.md` di subfolder dibaca ketika agent mulai bekerja di folder itu. OpenCode hanya membaca dari folder kerja ke atas. | ⚠️ |
| Plugin marketplace, status line, managed settings, agent teams | Belum dicek apakah OpenCode punya padanannya. | ⚠️ |

### Perbedaan pendekatan (bukan fitur eksklusif)

- **Skill dan command**: Claude Code menyatukannya, OpenCode memisahkannya. Skill dimuat oleh agent, command dipicu oleh pengguna.
- **Hooks**: Claude Code memakai konfigurasi JSON plus script shell. OpenCode memakai kode plugin, yang juga bisa menambah tool baru.
- **Kompatibilitas**: OpenCode membaca `CLAUDE.md` dan `.claude/skills/` sebagai fallback, sehingga konfigurasi Claude Code sederhana bisa langsung terbaca. Kompatibilitas ini bisa dimatikan dengan environment variable seperti `OPENCODE_DISABLE_CLAUDE_CODE=1`.

Belum ada fitur yang jelas hanya dimiliki OpenCode. Yang berbeda terutama cara strukturnya.

## Sumber

- [OpenCode: Rules](https://opencode.ai/docs/rules/)
- [OpenCode: Skills](https://opencode.ai/docs/skills)
- [OpenCode: Commands](https://opencode.ai/docs/commands.md)
- [OpenCode: Plugins](https://opencode.ai/en/docs/plugins)
- [Claude Code: Skills](https://code.claude.com/docs/en/skills)
- [Claude Code: Hooks](https://code.claude.com/docs/en/hooks-guide)
- [Claude Code: Settings](https://code.claude.com/docs/en/settings)
- [Claude Code: Features overview](https://code.claude.com/docs/en/features-overview)