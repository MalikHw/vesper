#!/usr/bin/env bash
# shellcheck disable=SC2034
# Nebula Linux — archiso profile (derived from archiso configs/releng)

iso_name="nebula"
iso_label="NEBULA_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="Nebula Linux <https://example.org/nebula>"
iso_application="Nebula Linux Live/Install Medium"
iso_version="$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y.%m.%d)"
install_dir="nebula"
buildmodes=('iso')
bootmodes=('bios.syslinux'
           'uefi.systemd-boot')
arch="x86_64"
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'zstd' '-Xcompression-level' '19' '-b' '1M')
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/etc/gshadow"]="0:0:400"
  ["/root"]="0:0:750"
  ["/root/.automated_script.sh"]="0:0:755"
  ["/etc/sudoers.d/10-nebula-live"]="0:0:440"
  ["/usr/local/bin/nebula-live-user"]="0:0:755"
  ["/usr/local/bin/nebula-install"]="0:0:755"
  ["/usr/local/bin/nebula-welcome"]="0:0:755"
  ["/usr/local/bin/nebula-hello"]="0:0:755"
  ["/usr/local/bin/choose-mirror"]="0:0:755"
  ["/usr/local/bin/livecd-sound"]="0:0:755"
)
