#!/usr/bin/env bash
# Instalacja serwera Skaniarza na Ubuntu 22.04 lub nowszym: sudo bash instaluj.sh skaniarz.netlogic.com.pl
set -euo pipefail
W=${SKANIARZ_WYDANIA:-https://raw.githubusercontent.com/Kontog23/Skaniarz-wydania/main}
[ "$(id -u)" = 0 ] || { echo "Uruchom przez sudo." >&2; exit 1; }
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL "$W/wersja.json" -o "$T/w.json"
wez() { python3 -c 'import json,sys;print(json.load(open(sys.argv[1]))[sys.argv[2]])' "$T/w.json" "$1"; }
curl -fsSL "$(wez serverUrl)" -o "$T/p.tar.gz"
echo "$(wez serverSha256)  $T/p.tar.gz" | sha256sum -c --quiet
mkdir "$T/p"; tar -xzf "$T/p.tar.gz" -C "$T/p" --no-same-owner
bash "$T/p/instalacja/skaniarz" instaluj "$T/p" "${1:-}"
