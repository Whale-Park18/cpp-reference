#!/usr/bin/env bash
set -euo pipefail

# Installs g++-15 (needed for C++26 support in cpp26/) via the
# ubuntu-toolchain-r/test PPA. Ubuntu 22.04 (jammy) only.

if command -v g++-15 >/dev/null 2>&1; then
    echo "g++-15 is already installed ($(g++-15 -dumpversion))."
    exit 0
fi

echo "Installing g++-15 from ppa:ubuntu-toolchain-r/test..."
sudo add-apt-repository -y ppa:ubuntu-toolchain-r/test
sudo apt-get update
sudo apt-get install -y g++-15

echo "Done. g++-15 $(g++-15 -dumpversion) installed."
