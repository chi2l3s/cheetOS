#!/usr/bin/env bash
# Read-only hardware survey of the target laptop. Run from any Linux live system.
# Serial numbers and MAC addresses are not collected, so the output can be committed.
set -euo pipefail

section() { printf '\n## %s\n' "$1"; }
run() {
    if command -v "$1" >/dev/null 2>&1; then
        "$@" 2>/dev/null || echo "(команда $1 завершилась с ошибкой)"
    else
        echo "(нет команды $1)"
    fi
}

section "Модель"
cat /sys/class/dmi/id/sys_vendor /sys/class/dmi/id/product_name 2>/dev/null || echo "(нет данных)"
section "Режим загрузки"
if [[ -d /sys/firmware/efi ]]; then echo UEFI; else echo "Legacy BIOS"; fi
section "Ядро"
uname -r
section "Процессор и память"
run lscpu
run free -h
section "PCI-устройства и драйверы"
run lspci -nnk
section "USB"
run lsusb
section "Разрешения экрана"
for c in /sys/class/drm/card*-*; do
    [[ -e $c/status && $(<"$c/status") == connected ]] || continue
    echo "${c##*/}: $(head -n1 "$c/modes")"
done
section "Устройства ввода"
grep -E '^N: Name=' /proc/bus/input/devices || echo "(нет данных)"
echo "Число касаний тачпада: sudo evemu-describe, строка ABS_MT_SLOT (max + 1)"
section "Диски (только чтение)"
run lsblk -o NAME,SIZE,TYPE,FSTYPE,ROTA
