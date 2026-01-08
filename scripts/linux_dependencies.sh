##!/bin/bash
set -e

# ------------------------------
# Dependency Checker by Package Manager
# ------------------------------

DEPS=("ffmpeg" "zip")

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

error()   { echo -e "${RED}[ERROR] $1${NC}"; exit 1; }
info()    { echo -e "${YELLOW}[INFO] $1${NC}"; }
success() { echo -e "${GREEN}[OK] $1${NC}"; }

# Detect root
if [ "$EUID" -eq 0 ]; then
  SUDO=""
else
  SUDO="sudo"
fi

# Detect package manager
if command -v apt >/dev/null 2>&1; then
  PM="apt"
  UPDATE_CMD="$SUDO apt update"
  INSTALL_CMD="$SUDO apt install -y"
elif command -v dnf >/dev/null 2>&1; then
  PM="dnf"
  UPDATE_CMD=""
  INSTALL_CMD="$SUDO dnf install -y"
elif command -v pacman >/dev/null 2>&1; then
  PM="pacman"
  UPDATE_CMD="$SUDO pacman -Sy"
  INSTALL_CMD="$SUDO pacman -S --noconfirm"
elif command -v zypper >/dev/null 2>&1; then
  PM="zypper"
  UPDATE_CMD=""
  INSTALL_CMD="$SUDO zypper install -y"
elif command -v apk >/dev/null 2>&1; then
  PM="apk"
  UPDATE_CMD="$SUDO apk update"
  INSTALL_CMD="$SUDO apk add"
else
  error "No supported package manager found"
fi

info "Detected package manager: $PM"

# Check missing dependencies
MISSING=()
for pkg in "${DEPS[@]}"; do
  if ! command -v "$pkg" >/dev/null 2>&1; then
    MISSING+=("$pkg")
  else
    success "$pkg found"
  fi
done

# Install missing
if [ ${#MISSING[@]} -ne 0 ]; then
  info "Missing packages: ${MISSING[*]}"

  [ -n "$UPDATE_CMD" ] && $UPDATE_CMD

  for pkg in "${MISSING[@]}"; do
    info "Installing $pkg..."
    $INSTALL_CMD "$pkg"
  done
else
  success "All dependencies already installed"
fi
