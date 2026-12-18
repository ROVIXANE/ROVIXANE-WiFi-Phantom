# 👻 ROVIXANE WiFi Phantom

**WiFi Penetration Testing Suite for Termux (Rooted Phone)**
**Termux-এ চলা WiFi security testing tool — rooted Android phone-এর জন্য**

![Version](https://img.shields.io/badge/version-3.0-blue)
![Platform](https://img.shields.io/badge/platform-Termux-orange)
![Root](https://img.shields.io/badge/root-required-red)
![License](https://img.shields.io/badge/license-MIT-green)

> ## ⚠️ Authorized Use Only — শুধু অনুমতি থাকলেই ব্যবহার করুন
>
> এই tool শুধুমাত্র **নিজের network** অথবা যেই network test করার **স্পষ্ট লিখিত অনুমতি (explicit written permission)** আছে, সেখানেই ব্যবহার করা যাবে।
> অন্যের network-এ অনুমতি ছাড়া ব্যবহার করা **আইনত দণ্ডনীয়** হতে পারে। অপব্যবহারের জন্য author দায়ী থাকবেন না।
>
> *This tool is for security research and testing your own network, or networks you have explicit written permission to test. The author is not responsible for misuse.*

---

## ✨ কেন WiFi Phantom? — Why WiFi Phantom?

বেশিরভাগ WiFi pentest tool হয় desktop-only (Kali), নয়তো অর্ধেক-ভাঙা Termux script। WiFi Phantom আলাদা:

- 📱 **Single script** — standard Termux package ছাড়া extra dependency নেই
- 🔍 **Auto-detect** — chipset আর WiFi interface নিজে খুঁজে নেয়
- 📶 MediaTek / Qualcomm / Realtek — বেশিরভাগ chipset-এ কাজ করে
- 📖 **Built-in wordlist** — `wordlists/rockyou-10000.txt`, আলাদা download লাগে না
- ⚡ **Quick mode** — এক command-এ পুরো test chain
- 🎨 Clean, colorized output
- 📝 Auto report — `data/reports/` ফোল্ডারে

---

## 📋 Requirements — যা যা লাগবে

| Requirement | বিবরণ |
|---|---|
| **Rooted Android phone** | Root access (`su`) অবশ্যই লাগবে |
| **Termux** | Latest version |
| **Supported chipset** | বেশিরভাগ MediaTek / Qualcomm ভালো কাজ করে |
| **Monitor mode support** | Handshake / deauth / PMKID-এর জন্য দরকার |

---

## 🚀 Install — ইনস্টল করার ধাপ

### ধাপ ১: Termux খুলে root নিন

```bash
su
cd /data/data/com.termux/files/usr
pkg update && pkg upgrade -y
```

### ধাপ ২: Repo clone করুন

```bash
cd ~
git clone https://github.com/ROVIXANE/ROVIXANE-WiFi-Phantom.git
cd ROVIXANE-WiFi-Phantom
chmod +x wifi-phantom.sh install.sh
```

### ধাপ ৩: Dependency install করুন

সবচেয়ে সহজ উপায় — installer script চালান:

```bash
bash install.sh
```

অথবা manually:

```bash
pkg install wireless-tools net-tools wpa_supplicant wpa_supplicant-util
pkg install aircrack-ng airodump-ng aireplay-ng
pkg install hcxtools hcxdumptool
pkg install reaver hashcat
```

> 💡 **Tip:** কোনো package default repo-তে না পেলে চেষ্টা করুন:
> ```bash
> pkg install termux-x11-es
> pkg install libnl
> pkg install libnl3
> ```

### ধাপ ৪: চালু করুন

```bash
./wifi-phantom.sh
```

---

## 🎛️ Interactive Menu — মেনু দিয়ে ব্যবহার

কোনো command ছাড়া চালালে menu আসবে। নম্বর চেপে option বেছে নিন:

```bash
./wifi-phantom.sh
```

| নম্বর | Option | কাজ |
|---|---|---|
| **1** | Scan Networks | আশেপাশের সব WiFi network দেখুন |
| **2** | Capture WPA Handshake | WPA/WPA2 handshake capture করুন |
| **3** | Crack WPA/WPA2 Password | Wordlist দিয়ে password crack করুন |
| **4** | WPS Scan | WPS-enabled network খুঁজুন |
| **5** | Reaver (WPS PIN) | Reaver দিয়ে WPS PIN recover করুন |
| **6** | Channel Survey | Channel 1/6/11-এর ব্যবহার দেখুন |
| **7** | Network Info | বর্তমান connection, IP, MAC দেখুন |
| **8** | Deauth Attack | Client disconnect করতে deauth পাঠান |
| **9** | PMKID Capture | Client ছাড়াই PMKID capture করুন |
| **10** | MAC Spoofing | WiFi MAC address বদলান |
| **11** | Connect Hidden Network | Hidden SSID-তে connect করুন |
| **12** | Connect to Network | WiFi network-এ connect করুন |
| **13** | Disconnect | WiFi থেকে disconnect করুন |
| **14** | Reports | তৈরি হওয়া report গুলো দেখুন |
| **15** | Exit | বের হয়ে যান |

---

## ⌨️ Direct Commands — সরাসরি command

Menu ছাড়া সরাসরিও চালানো যায়:

```bash
./wifi-phantom.sh <command> [args]
```

| Command | কাজ (বাংলা) | Example |
|---|---|---|
| `scan` | আশেপাশের network scan করুন | `./wifi-phantom.sh scan` |
| `handshake <BSSID>` | নির্দিষ্ট AP-র handshake capture | `./wifi-phantom.sh handshake AA:BB:CC:DD:EE:FF` |
| `crack <PCAP>` | Capture করা pcap crack করুন | `./wifi-phantom.sh crack data/captures/wpa_20260101_120000.pcap` |
| `quick <BSSID>` | এক command-এ পুরো chain: scan → deauth → capture → crack | `./wifi-phantom.sh quick AA:BB:CC:DD:EE:FF` |
| `deauth <BSSID>` | AP-র client দের deauth পাঠান | `./wifi-phantom.sh deauth AA:BB:CC:DD:EE:FF` |
| `wps` | WPS-enabled network scan | `./wifi-phantom.sh wps` |
| `reaver <BSSID>` | Reaver দিয়ে WPS PIN recover | `./wifi-phantom.sh reaver AA:BB:CC:DD:EE:FF` |
| `pmkid` | Client ছাড়া PMKID capture | `./wifi-phantom.sh pmkid` |
| `survey` | Channel utilization (1/6/11) | `./wifi-phantom.sh survey` |
| `mac <MAC>` | WiFi MAC address বদলান | `./wifi-phantom.sh mac AA:BB:CC:DD:EE:FF` |
| `hidden` | Hidden SSID-তে connect | `./wifi-phantom.sh hidden` |
| `connect` | WiFi network-এ connect | `./wifi-phantom.sh connect` |
| `disconnect` | WiFi disconnect | `./wifi-phantom.sh disconnect` |
| `info` | বর্তমান network info | `./wifi-phantom.sh info` |
| `report` | Report-এর তালিকা | `./wifi-phantom.sh report` |
| `help` | Help দেখুন (`--help` / `-h` ও চলবে) | `./wifi-phantom.sh help` |

> 📌 **নোট:** `<BSSID>` মানে target router-এর MAC address — আগে `scan` চালিয়ে BSSID জেনে নিন। `handshake`, `crack`, `reaver`, `deauth`, `mac`, `quick` — এগুলোতে argument না দিলে tool নিজে জিজ্ঞেস করবে।

### 🔁 সাধারণ workflow — উদাহরণ

```bash
# ১. আগে scan করে নিজের router-এর BSSID জানুন
./wifi-phantom.sh scan

# ২. নিজের router-এর handshake capture করুন
./wifi-phantom.sh handshake AA:BB:CC:DD:EE:FF

# ৩. Capture করা file crack করে দেখুন password কতটা শক্ত
./wifi-phantom.sh crack data/captures/wpa_20260101_120000.pcap

# ৪. Report দেখুন
./wifi-phantom.sh report
```

---

## 📶 Chipset Notes

| Chipset | Monitor mode | Deauth | PMKID |
|---|---|---|---|
| MediaTek MT7601/7603/7628 | ✓ | ✓ | ✓ |
| Qualcomm Atheros AR9271/9381 | ✓ | ✓ | ✓ |
| Realtek RTL8812/8821 | ✓ | ✓ | ✓ |
| MediaTek MT7910/7921 | ✓ | ✓ | ✓ |
| Some Broadcom | ✗ (no monitor) | ✗ | ✓ |

---

## 🗂️ Project Structure

```
ROVIXANE-WiFi-Phantom/
├── wifi-phantom.sh        # Main entry point (সব module এখানে)
├── install.sh             # Dependency installer
├── modules/               # Modular scripts
├── tools/                 # Tool helpers
├── lib/                   # Shared libraries
├── wordlists/
│   └── rockyou-10000.txt  # Built-in wordlist
├── views/                 # Display helpers
├── docs/
│   └── USAGE.md           # বিস্তারিত usage guide
└── data/
    ├── reports/           # Generated reports
    └── captures/          # Captured pcaps
```

বিস্তারিত জানতে দেখুন: [docs/USAGE.md](docs/USAGE.md)

---

## 📄 License

MIT — দেখুন [LICENSE](LICENSE)

## 👤 Author

**Imran Rafi (ROVIXANE)**
- GitHub: [ROVIXANE](https://github.com/ROVIXANE)
- Facebook: [গর্বঘর](https://facebook.com)
- YouTube: [Ordinary Riches](https://youtube.com)
