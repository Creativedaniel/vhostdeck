#!/usr/bin/env bash
# Vhostdeck: downloads the latest release, checks its signature and starts the installer.
#   curl -fsSL https://vhostdeck.creatived.it/get.sh | sudo bash
#   options for the installer:  … | sudo bash -s -- --no-mail
main() {
    set -euo pipefail; umask 022
    local base=${VHOSTDECK_BASE:-https://github.com/Creativedaniel/vhostdeck/releases/latest/download} dir
    say() { printf '\033[1;36m%s\033[0m\n' "$*"; }
    fail() { printf '\033[1;31m%s\033[0m\n' "$*" >&2; exit 1; }
    [[ $EUID -eq 0 ]] || fail "Run it as root: curl -fsSL https://vhostdeck.creatived.it/get.sh | sudo bash"
    [[ $(uname -m) == x86_64 ]] || fail "Vhostdeck needs a 64-bit x86 server (this one is $(uname -m))."
    . /etc/os-release
    [[ $ID == ubuntu && ( $VERSION_ID == 24.04 || $VERSION_ID == 22.04 ) ]] || fail "Vhostdeck needs Ubuntu 24.04 or 22.04 (this is $PRETTY_NAME)."
    command -v openssl >/dev/null && command -v curl >/dev/null || { apt-get update -qq; apt-get install -y -qq openssl curl ca-certificates; }
    dir=$(mktemp -d /root/vhostdeck-XXXXXX); cd "$dir"
    say "Downloading Vhostdeck…"
    curl -fSL --progress-bar -o vhostdeck.tar.gz "$base/vhostdeck.tar.gz" || fail "Download failed. Check the connection and try again."
    curl -fsSL -o vhostdeck.tar.gz.sig "$base/vhostdeck.tar.gz.sig" || fail "Signature not found: nothing was installed."
    cat > update.pub <<'KEY'
-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEArn1ntR90UImBx+qbNS8GoNVROBlCSN80t4A6X8SiSNI=
-----END PUBLIC KEY-----
KEY
    base64 -d vhostdeck.tar.gz.sig > sig.bin 2>/dev/null || fail "Signature not readable: nothing was installed."
    openssl pkeyutl -verify -pubin -inkey update.pub -rawin -in vhostdeck.tar.gz -sigfile sig.bin >/dev/null 2>&1 \
        || fail "The signature does not match: the file is damaged or was changed. Nothing was installed."
    say "Signature OK. Starting the installer…"
    tar xzf vhostdeck.tar.gz; cd vhostdeck
    bash install.sh --yes "$@" </dev/null
}
main "$@"
