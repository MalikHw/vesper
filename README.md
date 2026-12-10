# ✦ Vesper Linux — archiso profile

# A FULLY VIBECODED ARCH BASED LINUX DISTRO. MADE FOR THE PURPOSE OF TESTING CLAUDE'S IMAGINATION (yes. the prompt was "make an archiso releng profile. do whatever. be free"), also i am NOT maintaining it, I did it just to see what can claude fucking do.
An Arch Linux live ISO / installer built on archiso's `releng` profile.
**Sway** desktop, a purple dusk theme, NetworkManager, and a custom dialog-based installer.

## Build (on Arch Linux)

```bash
sudo pacman -S archiso
sudo mkarchiso -v -w /tmp/vesper-work -o ~/out vesper/
# → ~/out/vesper-YYYY.MM.DD-x86_64.iso
```
Hyprland needs GPU acceleration in VMs: use virtio-gpu with 3D (`-device virtio-vga-gl -display gtk,gl=on`),
or enable 3D acceleration in VirtualBox/VMware.

## What changed vs. releng

| Area | Change |
|------|--------|
| Branding | `vesper` name/label, boot menus (syslinux, GRUB, systemd-boot), generated splash + wallpaper, `/etc/issue`, motd, os-release (patched at boot) |
| Session | Auto-login as passwordless `live` user on tty1 → Hyprland (user created at boot by `vesper-live-setup.service`) |
| Desktop | Hyprland, Waybar, wofi, foot, mako, swaybg, grim/slurp, cliphist, PipeWire, Firefox, Thunar, GParted |
| Network | systemd-networkd + iwd → **NetworkManager** (nm-applet, `nmtui`), Bluetooth (bluez + blueman) |
| Config | All user config lives in `airootfs/etc/skel` (installed users get it too) |
| Installer | `airootfs/usr/local/bin/vesper-installer` — Super+I, the Waybar button, or `sudo vesper-installer` |
| Live overlay | `cow_spacesize=1G` on the kernel cmdline |

## Installer
UEFI → GPT + 1 GiB ESP + root, **systemd-boot**. BIOS → GPT + BIOS-boot + root, **GRUB**.
ext4 or btrfs (`@`, `@home`, zstd), zram swap, microcode auto-detected, locked root + sudo user.
Editions: *full* (installs `airootfs/usr/share/vesper/desktop-packages.txt` and copies the skel) or *minimal* (console).
It erases one whole disk after a confirmation page. The stock `archinstall` is still on the ISO.

## Tweaking
- Packages: `packages.x86_64` (keep `desktop-packages.txt` in sync for the installer's full edition)
- Hyprland: `airootfs/etc/skel/.config/hypr/hyprland.conf` — Super+/ shows the keybinding cheat sheet
- Palette: `#0f1020` bg · `#1a1b33` surface · `#b79cff` violet · `#ff8fb1` pink · `#ffb86c` amber · `#7ee0d1` teal
- Wallpaper: `airootfs/usr/share/backgrounds/vesper/wallpaper.png`

## Known caveats
- **Not build-tested** (written without an Arch host). If `mkarchiso` complains about a package name, fix `packages.x86_64`.
- No proprietary NVIDIA driver (mesa/nouveau only). Add `nvidia-open` + `nvidia-utils` if wanted.
- Hyprland config syntax changes between releases; if an error bar shows, run `hyprctl configerrors`.
- The live session is intentionally open: passwordless `live` user with NOPASSWD sudo/polkit. The installed system is not.

## Rule of thumb when editing
archiso copies `airootfs/` **before** installing packages. Never put a file in `airootfs/` that a package also ships
(e.g. `/etc/skel/.zshrc`, `/etc/os-release`) — pacman aborts with "exists in filesystem". Files in a package's
`backup=()` list (`/etc/motd`, `/etc/issue`, `/etc/passwd`…) are fine. Use `~/.zshrc.local`, hooks, or the boot-time script instead.
