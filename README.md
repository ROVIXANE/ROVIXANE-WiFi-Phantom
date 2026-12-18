# WiFi Phantom — README

**WiFi Penetration Testing Suite for Termux (Rooted Phone)**

![Version](https://img.shields.io/badge/version-3.0-blue)
![Termux](https://img.shields.io/badge/platform-Termux-orange)
![Root](https://img.shields.io/badge/root-required-red)
![License](https://img.shields.io/badge/license-MIT-green)

> **⚠️ Authorized use only:** This tool is for security research and testing **your own network** or networks you have **explicit written permission** to test. Using it against networks you do not own or have permission to test may be illegal. The author is not responsible for misuse.

## Why WiFi Phantom?

Most WiFi pentest tools for Android are either:
- Desktop-only (Kali, Backtrack)
- Half-baked Termux scripts that break on most chipsets
- Overcomplicated multi-tool wrappers

**WiFi Phantom** is different:
- Single script, zero dependencies beyond standard Termux packages
- Auto-detects your chipset and WiFi interface
- Works on most MediaTek / Qualcomm / Realtek chipsets
- Built-in wordlist (396 words) — no extra download needed
- One-command quick attack chain
- Clean, colorized output
- Auto-generates reports in `data/reports/`

## Quick start

```bash
su
cd /data/data/com.termux/files/usr
pkg install aircrack-ng airodump-ng aireplay-ng hcxtools hcxdumptool reaver hashcat

cd ~/ROVIXANE-WiFi-Phantom
chmod +x wifi-phantom.sh
./wifi-phantom.sh
```

## Features

- **Scan** — list all nearby networks
- **Handshake capture** — auto-deauth + capture 4-way handshake
- **Crack** — aircrack-ng / hashcat with wordlist
- **WPS scan + Reaver** — find and crack WPS PINs
- **Deauth** — broadcast or targeted deauth attacks
- **PMKID** — capture PMKIDs without a client
- **Channel survey** — ch 1/6/11 utilization
- **MAC spoof** — change WiFi MAC
- **Hidden network connect** — connect to SSIDs that don't broadcast
- **Quick** — full attack chain in one command
- **Reports** — auto-generated pentest reports

## License

MIT — see [LICENSE](LICENSE)

## Author

**Imran Rafi (ROVIXANE)**
- GitHub: [ROVIXANE](https://github.com/ROVIXANE)
- Facebook: [গর্বঘর](https://facebook.com)
- YouTube: [Ordinary Riches](https://youtube.com)
