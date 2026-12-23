#!/usr/bin/env bash
# Install R3BL Patched Nerd Fonts on Linux and macOS from the latest GitHub Release.
#
# Usage:
#   ./install.sh                  Install both Fantasque and Julia fonts (default)
#   ./install.sh --fantasque      Install Fantasque Sans Nerd Font R3BL only
#   ./install.sh --julia          Install Julia Nerd Font R3BL only
#   ./install.sh --help           Show this help message
#
# One-line remote install:
#   curl -fsSL https://raw.githubusercontent.com/r3bl-org/r3bl-patched-fonts/main/install.sh | bash

set -euo pipefail

RELEASE_BASE_URL="https://github.com/r3bl-org/r3bl-patched-fonts/releases/latest/download"

usage() {
    cat <<'EOF'
Install R3BL Patched Nerd Fonts (Linux & macOS)

Usage:
  install.sh [OPTIONS]

Options:
  --fantasque   Install Fantasque Sans Nerd Font R3BL (Standard, Mono, Propo)
  --julia       Install Julia Nerd Font R3BL (Standard, Mono, Propo)
  -h, --help    Show this help message

When no font flag is passed, both font families are installed.
Fonts are downloaded from:
  https://github.com/r3bl-org/r3bl-patched-fonts/releases/latest
EOF
}

install_fantasque=0
install_julia=0

while [[ $# -gt 0 ]]; do
    case "$1" in
        --fantasque)
            install_fantasque=1
            ;;
        --julia)
            install_julia=1
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            echo "Error: unknown option '$1'" >&2
            echo "Run with --help for usage." >&2
            exit 1
            ;;
    esac
    shift
done

if [[ $install_fantasque -eq 0 && $install_julia -eq 0 ]]; then
    install_fantasque=1
    install_julia=1
fi

# Detect OS and target font installation directory
OS_NAME="$(uname -s)"
case "$OS_NAME" in
    Linux)
        FONT_BASE_DIR="${HOME}/.local/share/fonts/r3bl-patched-fonts"
        ;;
    Darwin)
        FONT_BASE_DIR="${HOME}/Library/Fonts/r3bl-patched-fonts"
        ;;
    *)
        echo "Error: unsupported OS '${OS_NAME}'." >&2
        echo "On Windows, download the .zip bundles manually from:" >&2
        echo "  https://github.com/r3bl-org/r3bl-patched-fonts/releases/latest" >&2
        exit 1
        ;;
esac

# Check required CLI dependencies
for tool in curl unzip; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "Error: required tool '${tool}' is not installed." >&2
        exit 1
    fi
done

TMP_DIR="$(mktemp -d)"
cleanup() {
    rm -rf "$TMP_DIR"
}
trap cleanup EXIT

install_bundle() {
    local bundle_name="$1"
    local zip_file="${TMP_DIR}/${bundle_name}.zip"
    local stage_dir="${TMP_DIR}/${bundle_name}"
    local dest_dir="${FONT_BASE_DIR}/${bundle_name}"
    local url="${RELEASE_BASE_URL}/${bundle_name}.zip"

    echo "==> Downloading ${bundle_name}.zip..."
    curl -fsSL "$url" -o "$zip_file"

    mkdir -p "$stage_dir"
    unzip -qo "$zip_file" -d "$stage_dir"

    local ttf_count
    ttf_count="$(find "$stage_dir" -maxdepth 2 -type f -name '*.ttf' | wc -l | tr -d ' ')"
    if [[ "$ttf_count" -eq 0 ]]; then
        echo "Error: downloaded archive '${bundle_name}.zip' contained no .ttf files." >&2
        exit 1
    fi

    # Replace only this font's isolated subdirectory for clean, collision-free upgrades
    mkdir -p "$FONT_BASE_DIR"
    rm -rf "$dest_dir"
    mkdir -p "$dest_dir"
    cp -R "${stage_dir}/." "$dest_dir/"

    echo "    Installed ${ttf_count} font files -> ${dest_dir}"
}

echo "R3BL Patched Fonts Installer (${OS_NAME})"
echo "Target directory: ${FONT_BASE_DIR}"
echo ""

if [[ $install_fantasque -eq 1 ]]; then
    install_bundle "FantasqueSansNerdFontR3BL"
fi

if [[ $install_julia -eq 1 ]]; then
    install_bundle "JuliaNerdFontR3BL"
fi

if [[ "$OS_NAME" == "Linux" ]]; then
    if command -v fc-cache >/dev/null 2>&1; then
        echo ""
        echo "==> Refreshing fontconfig cache..."
        fc-cache -f "$FONT_BASE_DIR"
        echo "    Font cache updated."
    else
        echo ""
        echo "Note: 'fc-cache' not found; restart apps or install fontconfig to refresh cache."
    fi
fi

echo ""
echo "Installation complete! Available font families:"
if [[ $install_fantasque -eq 1 ]]; then
    echo "  - Fantasque Sans Nerd Font R3BL"
    echo "  - Fantasque Sans Nerd Font Mono R3BL"
    echo "  - Fantasque Sans Nerd Font Propo R3BL"
fi
if [[ $install_julia -eq 1 ]]; then
    echo "  - Julia Nerd Font R3BL"
    echo "  - Julia Nerd Font Mono R3BL"
    echo "  - Julia Nerd Font Propo R3BL"
fi
echo ""
echo "Tip: Restart already-open editors/terminals so they pick up the newly installed fonts."
