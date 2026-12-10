#!/usr/bin/env bash
# shellcheck disable=SC2034

iso_name="vesper"
iso_label="VESPER_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="Vesper Linux <https://example.org/vesper>"
iso_application="Vesper Linux Live/Installer"
iso_version="$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y.%m.%d)"
install_dir="arch"
bootmodes=('bios.syslinux'
           'uefi.systemd-boot')
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'xz' '-Xbcj' 'x86,arm64' '-b' '1M' '-Xdict-size' '1M')
bootstrap_tarball_compression=('zstd' '-c' '-T0' '--auto-threads=logical' '--long' '-19')
kernel_params_aarch64="clk_ignore_unused pd_ignore_unused arm64.nopauth"
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/root"]="0:0:750"
  ["/root/.automated_script.sh"]="0:0:755"
  ["/root/.gnupg"]="0:0:700"
  ["/usr/local/bin/choose-mirror"]="0:0:755"
  ["/usr/local/bin/Installation_guide"]="0:0:755"
  ["/usr/local/bin/livecd-sound"]="0:0:755"
  ["/etc/sudoers.d"]="0:0:750"
  ["/etc/sudoers.d/10-vesper-live"]="0:0:440"
  ["/usr/local/bin/vesper-live-setup"]="0:0:755"
  ["/usr/local/bin/vesper-installer"]="0:0:755"
  ["/usr/local/bin/vesper-welcome"]="0:0:755"
  ["/usr/local/bin/vesper-session"]="0:0:755"
  ["/usr/local/bin/vesper-keys"]="0:0:755"
  ["/usr/local/bin/vesper-powermenu"]="0:0:755"
  ["/usr/local/bin/vesper-screenshot"]="0:0:755"
)
