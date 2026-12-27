# Arch-Helper

![Arch-Helper main screen](https://i.ibb.co/Ng3PHPp2/image.png)

Post-install, diagnostics and maintenance toolbox for Arch Linux with KDE Plasma.

## Requirements 🚨

Arch-Helper is a starting point: it assumes you have already installed Arch with KDE and picked your NVIDIA/AMD/Intel drivers during installation.

## How to use ❓
**Copy and paste this command into a terminal:** 🚀
```
curl -fsSL https://raw.githubusercontent.com/Kxinha/Arch-Helper/main/ArchHelper.sh | bash
```

**To update it later**, open **Updates** and choose **Update ArchHelper itself**. It downloads the newest version, installs it and restarts. Running the command above again works too.

## Why it exists ❓

More and more people are leaving Windows for a lean distro like Arch, and that is how **ArchHelper** was born.

It comes from love for Arch Linux and a wish to help people who haven't switched yet, or who just installed Linux and feel lost in the first steps. The idea is a simple, visual and direct starting point that never hides what is happening underneath.

ArchHelper doesn't try to turn Linux into Windows. It tries to show that Linux can be understood, tuned and used safely, even without terminal experience.

## What can it do ❓

The home screen shows a summary of the current system:

- distro, host, running kernel and uptime
- graphical session, KDE/Plasma, local IPv4 and IPv6
- detected disks, root partition usage and installed packages
- AUR/foreign packages, orphan packages and helpers like yay/paru
- bootloader, EFI, boot time and important services
- SSH, Flatpak and GPU status

Its menus cover post-install, diagnostics, programs, network, tweaks and maintenance. It also helps with common tasks: installing codecs, tuning PipeWire, setting up Fastfetch, installing popular apps, opening firewall ports, configuring ZeroTier, fixing KDE issues, restoring GRUB, fixing dirty NTFS volumes, setting a static IP or DHCP, and keeping the system up to date.

Before running anything that changes the system, ArchHelper shows what it will do and the exact command, and asks for confirmation. You don't just click and wait: you learn what is being done.

## Why Arch ❓

Arch stands for freedom, control and learning. Coming from Windows it can look hard at first, but it is also one of the best ways to really understand Linux.

ArchHelper exists to lower that initial barrier: it organizes important tasks, shows essential system information and helps you gain the confidence to keep using Linux.

## License

[GPL-3.0-or-later](LICENSE). Copyright (C) 2026 Kxinha.

You can use, change and share this project. If you share it, changed or not, the source code has to stay open under the same license, and the credit to Kxinha with the link to this repository has to stay. That credit is an additional term under section 7(b) of the GPL, written at the end of [LICENSE](LICENSE).
