#!/usr/bin/env bash
# Repository sanity checks: required files, forbidden files, secrets, links, task state.
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
err() { echo "ОШИБКА: $*" >&2; fail=1; }

for f in AGENTS.md README.md docs/TZ.md docs/ARCHITECTURE.md docs/STATUS.md \
         docs/TASKS.md docs/DECISIONS.md docs/ASSETS.md packages.txt .gitignore; do
    [[ -f $f ]] || err "нет файла $f"
done

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    files=$(git ls-files --cached --others --exclude-standard)
    bad=$(git ls-files | grep -E '^(reference|local-assets)/|\.(iso|img|pem|key)$' || true)
    [[ -z $bad ]] || err "запрещённые файлы в git: $bad"
else
    files=$(find . -type f -not -path './reference/*' -not -path './local-assets/*' | sed 's#^\./##')
fi

secret_re='ghp_[A-Za-z0-9]{36}|github_pat_[A-Za-z0-9_]{40,}|BEGIN [A-Z ]*PRIVATE KEY'
while IFS= read -r f; do
    [[ -f $f ]] || continue
    if grep -IqE "$secret_re" -- "$f"; then err "похоже на секрет: $f"; fi
done <<<"$files"

while IFS= read -r md; do
    [[ $md == *.md && -f $md ]] || continue
    while IFS= read -r link; do
        link=${link#](}; link=${link%)}; link=${link%%#*}
        [[ -z $link || $link == http* ]] && continue
        [[ -e "$(dirname "$md")/$link" ]] || err "битая ссылка в $md: $link"
    done < <(grep -oE '\]\([^) ]+\)' "$md" || true)
done <<<"$files"

active=$(grep -cE '^- \[~\]' docs/TASKS.md || true)
(( active <= 1 )) || err "в работе больше одной задачи: $active"

(( fail == 0 )) && echo "Проверки пройдены"
exit "$fail"
