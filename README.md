# Zero Trace OS — Stick Edition

Privacy-first live USB operating system based on Debian 13 Trixie + XFCE.

Boot from USB, work anonymously, shutdown leaves zero traces.

## Features

- **Mullvad Browser** — anti-fingerprinting, no tracking
- **LibreWolf** — daily use browser with Mullvad SOCKS5 proxy
- **Mullvad VPN** via WireGuard — kill-switch included
- **ZeroTraceVault** — LUKS2 AES-256 encrypted storage
- **Zero traces** — read-only system, clean on every reboot
- **Panic Button** — Super+Delete wipes RAM and shuts down instantly
- **USBKill** — auto-shutdown if USB stick is removed

## Applications

LibreOffice, Thunderbird, KeePassXC, VeraCrypt, FreeTube, GIMP, VLC, Okular, Kleopatra

## Build Requirements

- Debian/Ubuntu with live-build installed
- 15GB free disk space
- Internet connection

## Build Instructions

\`\`\`bash
git clone https://github.com/zerotraceos/zerotrace-os-stick.git
cd zerotrace-os-stick/live-build
sudo lb clean --purge && sudo lb build
\`\`\`

## Configuration

Copy scripts/phantom-admin.sh.example to scripts/phantom-admin.sh and fill in your Cloudflare R2 credentials.

## License

Zero Trace OS scripts: Proprietary © 2026 Zero Trace OS
Included open source software: see LICENSES.txt

## Website

https://zerotraceos.com
