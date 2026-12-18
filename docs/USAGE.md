# ROVIXANE WiFi Phantom

**WiFi Penetration Testing Suite for Termux + Rooted Phone**

A comprehensive, modular WiFi penetration testing tool that runs entirely on a
rooted Android phone in Termux. Built for the ROVIXANE project by Imran Rafi.

## What it does

| Module | Description |
|---|---|
| **Scan** | List all nearby WiFi networks (SSID, BSSID, channel, WPA, signal) |
| **Handshake** | Capture WPA/WPA2 4-way handshakes with auto-deauth |
| **Crack** | Crack WPA/WPA2 passwords with aircrack-ng / hashcat + wordlist |
| **WPS Scan** | Find WPS-enabled access points |
| **Reaver** | Recover WPS PIN (reaver with -K 1) |
| **Deauth** | Send deauth frames to disconnect clients (broadcast or targeted) |
| **PMKID** | Capture PMKID without needing a client (hcxdumptool) |
| **Channel Survey** | Check channel utilization on 1/6/11 |
| **MAC Spoof** | Change the phone's WiFi MAC address |
| **Hidden Connect** | Connect to a hidden SSID by BSSID + SSID + key |
| **Connect / Disconnect** | Manage WiFi connections via wpa_supplicant |
| **Network Info** | Show current connection status, IP, MAC |
| **Reports** | List generated pentest reports |
| **Quick** | One-command full attack chain (scan→deauth→capture→crack) |

## Requirements

- **Termux** (latest) on a **rooted** phone
- Root access (`su`)
- Supported chipset (most MediaTek / Qualcomm work well)

## Install

```bash
# 1. Open Termux, get root
$ su
$ cd /data/data/com.termux/files/usr
$ pkg update && pkg upgrade -y

# 2. Install required packages
$ pkg install wireless-tools net-tools wpa_supplicant wpa_supplicant-util
$ pkg install aircrack-ng airodump-ng aireplay-ng
$ pkg install hcxtools hcxdumptool
$ pkg install reaver hashcat

# 3. Clone / copy WiFi-Phantom
$ cd ~
$ git clone https://github.com/ROVIXANE/ROVIXANE-WiFi-Phantom.git
$ cd ROVIXANE-WiFi-Phantom
$ chmod +x wifi-phantom.sh

# 4. Run
$ ./wifi-phantom.sh
```

> **Tip:** If a package isn't in the default repo, try:
> ```
> pkg install termux-x11-es
> pkg install libnl
> pkg install libnl3
> ```

## Usage

### Interactive menu
```bash
./wifi-phantom.sh
```

### Direct commands
```bash
# Scan all nearby networks
./wifi-phantom.sh scan

# Capture WPA handshake on a specific AP
./wifi-phantom.sh handshake AA:BB:CC:DD:EE:FF

# Crack a captured pcap
./wifi-phantom.sh crack data/captures/wpa_20260101_120000.pcap

# Full quick attack (scan→deauth→capture→crack)
./wifi-phantom.sh quick AA:BB:CC:DD:EE:FF

# Deauth all clients on an AP
./wifi-phantom.sh deauth AA:BB:CC:DD:EE:FF

# WPS scan
./wifi-phantom.sh wps

# Reaver WPS PIN recovery
./wifi-phantom.sh reaver AA:BB:CC:DD:EE:FF

# PMKID capture (no client needed)
./wifi-phantom.sh pmkid

# Channel survey
./wifi-phantom.sh survey

# Spoof MAC
./wifi-phantom.sh mac AA:BB:CC:DD:EE:FF

# Connect to a hidden network
./wifi-phantom.sh hidden

# Connect to a network
./wifi-phantom.sh connect

# Disconnect
./wifi-phantom.sh disconnect

# Show current network info
./wifi-phantom.sh info

# List reports
./wifi-phantom.sh report

# Help
./wifi-phantom.sh help
```

## Project structure

```
ROVIXANE-WiFi-Phantom/
├── wifi-phantom.sh        # Main entry point (all modules)
├── modules/               # Modular scripts (can be sourced)
├── tools/                 # Tool helpers
├── lib/                   # Shared libraries
├── wordlists/
│   └── rockyou-10000.txt  # Built-in wordlist (396 words)
├── views/                 # Display helpers
├── docs/                  # Documentation
│   └── USAGE.md           # This file
└── data/
    ├── reports/           # Generated reports
    └── captures/          # Captured pcaps
```

## Chipset notes

| Chipset | Monitor mode | Deauth | PMKID |
|---|---|---|---|
| MediaTek MT7601/7603/7628 | ✓ | ✓ | ✓ |
| Qualcomm Atheros AR9271/9381 | ✓ | ✓ | ✓ |
| Realtek RTL8812/8821 | ✓ | ✓ | ✓ |
| MediaTek MT7910/7921 | ✓ | ✓ | ✓ |
| Some Broadcom | ✗ (no monitor) | ✗ | ✓ |

## License

MIT
