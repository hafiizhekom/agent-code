<<<<<<<< HEAD:opencode/.opencode/skills/release-notes/scripts/collect-commits.sh
#!/usr/bin/env bash
# Mengumpulkan data commit untuk release notes. Hanya membaca repo.
# Pemakaian: collect-commits.sh [ref_awal] [ref_akhir]
# Tanpa ref_awal, dipakai tag terakhir yang dapat dijangkau dari ref_akhir.
# Tanpa ref_akhir, dipakai HEAD.

set -euo pipefail

from_ref="${1:-}"
to_ref="${2:-HEAD}"

if [ -z "$from_ref" ]; then
  from_ref="$(git describe --tags --abbrev=0 "$to_ref" 2>/dev/null || true)"
fi

if [ -n "$from_ref" ]; then
  range="${from_ref}..${to_ref}"
else
  range="$to_ref"
fi

echo "RANGE: ${range}"

echo "---COMMITS---"
git log "$range" --no-merges --max-count=200 --pretty=format:'%h|%s|%an|%ad' --date=short
echo

echo "---BREAKING---"
git log "$range" --no-merges --grep='BREAKING CHANGE' --pretty=format:'%h|%s'
echo

echo "---FILES---"
if [ -n "$from_ref" ]; then
  git diff --stat "$from_ref" "$to_ref" | tail -n 25
else
  echo "(tidak ada tag; ringkasan file dilewati)"
fi
========
#!/usr/bin/env bash
# Mengumpulkan data commit untuk release notes. Hanya membaca repo.
# Pemakaian: collect-commits.sh [ref_awal] [ref_akhir]
# Tanpa ref_awal, dipakai tag terakhir yang dapat dijangkau dari ref_akhir.
# Tanpa ref_akhir, dipakai HEAD.

set -euo pipefail

from_ref="${1:-}"
to_ref="${2:-HEAD}"

if [ -z "$from_ref" ]; then
  from_ref="$(git describe --tags --abbrev=0 "$to_ref" 2>/dev/null || true)"
fi

if [ -n "$from_ref" ]; then
  range="${from_ref}..${to_ref}"
else
  range="$to_ref"
fi

echo "RANGE: ${range}"

echo "---COMMITS---"
git log "$range" --no-merges --max-count=200 --pretty=format:'%h|%s|%an|%ad' --date=short
echo

echo "---BREAKING---"
git log "$range" --no-merges --grep='BREAKING CHANGE' --pretty=format:'%h|%s'
echo

echo "---FILES---"
if [ -n "$from_ref" ]; then
  git diff --stat "$from_ref" "$to_ref" | tail -n 25
else
  echo "(tidak ada tag; ringkasan file dilewati)"
fi
>>>>>>>> antigravity:antigravity/.agent/skills/release-notes/scripts/collect-commits.sh
