#!/usr/bin/env bash
# Variables consumed by mkarchiso.
# shellcheck disable=SC2034

iso_name='cheetos'
iso_label='CHEETOS_20261209'
iso_publisher='cheetOS <https://github.com/chi2l3s/cheetOS>'
iso_application='cheetOS Live'
iso_version='2026.12.09'
install_dir='cheetos'
arch='x86_64'
bootmodes=('uefi.grub')
pacman_conf='pacman.conf'
airootfs_image_type='squashfs'
airootfs_image_tool_options=('-comp' 'zstd')
file_permissions=(
    ['/usr/lib/cheetos/start-live-session']='0:0:755'
    ['/usr/lib/cheetos/live-desktop']='0:0:755'
)
