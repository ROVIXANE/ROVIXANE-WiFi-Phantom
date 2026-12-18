#!/data/data/com.termux/files/usr/bin/bash
# Install WiFi Phantom dependencies in Termux
# Run: bash install.sh

set -e

PREFIX="/data/data/com.termux/files/usr"
R=$'\e[0;31m'; G=$'\e[0;32m'; Y=$'\e[1;33m'; D=$'\e[0;90m'; N=$'\e[0m'
BOLD=$'\e[1m'

log()  { printf "  ${G}▸${N} %s\n" "$*"; }
warn() { printf "  ${Y}⚠${N} %s\n" "$*"; }
ok()   { printf "  ${G}✓${N} ${BOLD}%s${N}\n" "$*"; }
err()  { printf "  ${R}✗${N} ${BOLD}ERROR:${N} %s\n" "$*" >&2; }

printf "\n${D}╔══════════════════════════════════════════════════╗${N}\n"
printf "${D}║${N}  ${BOLD}WiFi Phantom — Termux Dependency Installer${N}  ${D}║${N}\n"
printf "${D}╚══════════════════════════════════════════════════╝${N}\n\n"

# Check if in Termux
if [ "$PREFIX" != "/data/data/com.termux/files/usr" ]; then
    warn "Not running in Termux? Some packages may fail."
fi

# Check root
if [ "$(id -u)" -ne 0 ]; then
    warn "Running without root. Some steps may require su."
    printf "  Tip: run '%s' first, then re-run this installer.\n" "${Y}su${N}"
fi

# Update package lists
log "Updating package lists..."
pkg update -y 2>/dev/null || warn "pkg update failed — continuing"

# Install core packages
log "Installing core packages..."
pkg install -y \
    wireless-tools \
    net-tools \
    wpa_supplicant \
    wpa_supplicant-util \
    2>/dev/null || warn "Some core packages failed"

# Install aircrack suite
log "Installing aircrack-ng suite..."
pkg install -y \
    aircrack-ng \
    airodump-ng \
    aireplay-ng \
    2>/dev/null || warn "aircrack suite failed — may need: pkg install aircrack-ng"

# Install hcx tools
log "Installing hcx tools..."
pkg install -y \
    hcxtools \
    hcxdumptool \
    2>/dev/null || warn "hcx tools failed"

# Install reaver
log "Installing reaver..."
pkg install -y reaver 2>/dev/null || warn "reaver failed"

# Install hashcat (large, may take a while)
log "Installing hashcat (this can take a while)..."
pkg install -y hashcat 2>/dev/null || warn "hashcat failed"

# Verify
printf "\n${D}──────────────────────────────────────────────────────────${N}\n"
printf "${BOLD}  Installed tools:${N}\n"

for tool in wpa_cli iw wpa_supplicant airodump-ng aireplay-ng \
            aircrack-ng hcxpcapngtool hcxdumptool reaver hashcat; do
    if command -v "$tool" &>/dev/null; then
        printf "  ${G}✓${N} %s\n" "$tool"
    else
        printf "  ${D}  (not found) ${tool}${N}\n"
    fi
done

printf "${D}──────────────────────────────────────────────────────────${N}\n\n"
ok "Installation complete!"
printf "  Run WiFi Phantom: %s\n" "${BOLD}./wifi-phantom.sh${N}\n\n"
