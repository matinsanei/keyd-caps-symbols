#!/usr/bin/env bash
# Install the Caps Lock symbol layer for keyd.
set -euo pipefail

if ! command -v keyd.rvaiya >/dev/null 2>&1; then
    echo "keyd is not installed. Install it first:"
    echo "  sudo apt install keyd"
    exit 1
fi

sudo mkdir -p /etc/keyd
sudo install -m 644 default.conf /etc/keyd/default.conf
sudo systemctl enable --now keyd
sudo keyd.rvaiya reload
echo "Done. Hold Caps Lock and press a key."
