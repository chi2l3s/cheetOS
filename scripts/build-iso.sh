#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd -- "$(dirname -- "$0")/.." && pwd -P)
profile_dir="$repo_dir/iso/profile"

if (( $# != 0 )); then
    echo 'Usage: sudo bash scripts/build-iso.sh' >&2
    exit 2
fi

if (( EUID != 0 )); then
    echo 'Run this command as root inside the Arch Linux build VM.' >&2
    exit 1
fi

if ! systemd-detect-virt --quiet --vm || systemd-detect-virt --quiet --container ||
    ! grep -Fxq 'ID=arch' /etc/os-release || [[ $(uname -m) != x86_64 ]]; then
    echo 'An x86_64 Arch Linux VM is required.' >&2
    exit 1
fi

if [[ $(pacman -Q archiso) != 'archiso 92-1' ]] || ! command -v grub-mkstandalone >/dev/null; then
    echo 'Install the build tools from the snapshot as described in iso/README.md.' >&2
    exit 1
fi

mkdir -p -- "$repo_dir/work" "$repo_dir/out"
work_dir=$(mktemp -d -- "$repo_dir/work/cheetos.XXXXXXXX")
result_dir=$(mktemp -d -- "$repo_dir/out/cheetos.XXXXXXXX")

mkarchiso -v -m iso -w "$work_dir" -o "$result_dir" "$profile_dir"

cp -- "$work_dir/iso/cheetos/pkglist.x86_64.txt" "$result_dir/"
(
    cd -- "$result_dir"
    sha256sum -- cheetos-*.iso > SHA256SUMS
)
chmod 0755 -- "$result_dir"
printf 'Build output: %s\n' "$result_dir"
