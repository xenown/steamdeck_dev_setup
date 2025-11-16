#!/bin/bash

# Make sure you entered into your distro
# distrobox enter ubuntu

# Vibe coding...

# 1. Download the latest VSCodium release for Ubuntu
set -e

ARCH=amd64
# deb format for ubuntu
FORMAT="deb"

# Get the latest release tag from GitHub API
LATEST_TAG=$(curl -s https://api.github.com/repos/VSCodium/vscodium/releases/latest | grep -Po '"tag_name": "\K.*?(?=")')
if [ -z "$LATEST_TAG" ]; then
    echo "❌ Failed to fetch latest version."
    exit 1
fi

# Construct download URL
# Something like https://github.com/VSCodium/vscodium/releases/download/1.105.17075/codium_1.105.17075_amd64.deb
BASE_URL="https://github.com/VSCodium/vscodium/releases/download/${LATEST_TAG}"
FILE_NAME="codium_${LATEST_TAG}_${ARCH}.${FORMAT}"
DOWNLOAD_URL="${BASE_URL}/${FILE_NAME}"

# If the file doesn’t exist (e.g. format not available), fallback to .tar.gz
if ! curl -fsI "$DOWNLOAD_URL" >/dev/null; then
    echo "⚠️  ${DOWNLOAD_URL} not valid"
    exit 2
fi

echo "⬇️  Downloading VSCodium ${LATEST_TAG} for ${ARCH}..."
curl -L -o "$FILE_NAME" "$DOWNLOAD_URL"

echo "✅ Downloaded: $FILE_NAME"

# Install vscodium
echo "📦 Installing .deb package (requires sudo)..."
sudo dpkg -i "$FILE_NAME" || sudo apt-get -f install -y

# Expose codium as a launchable app from explorer
distrobox-export --app codium

