#!/bin/bash

# goat boot animation script 
# Creates a Magisk boot animation module from an MP4 file

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to show error messages
error_exit() {
    echo -e "${RED}[ERROR] $1${NC}"
    exit 1
}

# Function to show success messages
success_msg() {
    echo -e "${GREEN}[SUCCESS] $1${NC}"
}

# Function to show information messages
info_msg() {
    echo -e "${YELLOW}[INFO] $1${NC}"
}

# Check if MP4 file was provided
if [ $# -eq 0 ]; then
    echo "Usage: $0 <file.mp4> [module_name]"
    echo "Example: $0 bootanimation.mp4 goatbootanimation"
    exit 1
fi

MP4_FILE="$1"
MODULE_NAME="${2:-goatbootanimation}"

# Verify that MP4 file exists
if [ ! -f "$MP4_FILE" ]; then
    error_exit "File $MP4_FILE does not exist"
fi

# Check dependencies
info_msg "Checking dependencies..."

command -v zip >/dev/null 2>&1 || error_exit "zip is not installed. Install with: sudo apt install zip"
command -v ffmpeg >/dev/null 2>&1 || error_exit "ffmpeg is not installed. Install with: sudo apt install ffmpeg"

# Create temporary directory
TEMP_DIR="magisk_${MODULE_NAME}_temp"
FINAL_ZIP="${MODULE_NAME}.zip"

info_msg "Creating Magisk module structure..."

# Create necessary directories
mkdir -p "$TEMP_DIR"
mkdir -p "$TEMP_DIR/META-INF/com/google/android"
mkdir -p "$TEMP_DIR/system/product/media"

# Create update-binary
cat > "$TEMP_DIR/META-INF/com/google/android/update-binary" << 'EOF'
#!/sbin/sh

#################
# Initialization
#################

umask 022

# echo before loading util_functions
ui_print() { echo "$1"; }

require_new_magisk() {
  ui_print "*******************************"
  ui_print " Please install Magisk v20.4+! "
  ui_print "*******************************"
  exit 1
}

#########################
# Load util_functions.sh
#########################

OUTFD=$2
ZIPFILE=$3

mount /data 2>/dev/null

[ -f /data/adb/magisk/util_functions.sh ] || require_new_magisk
. /data/adb/magisk/util_functions.sh
[ $MAGISK_VER_CODE -lt 20400 ] && require_new_magisk

install_module

exit 0
EOF

chmod 755 "$TEMP_DIR/META-INF/com/google/android/update-binary"

# Create updater-script
cat > "$TEMP_DIR/META-INF/com/google/android/updater-script" << EOF
#MAGISK
EOF

# Create module.prop
cat > "$TEMP_DIR/module.prop" << EOF
id=${MODULE_NAME}
name=${MODULE_NAME}
version=v1.0
versionCode=1
author=Endersan17
description=Custom boot animation created from MP4 by goat boot animation
EOF

# Create customize.sh file
cat > "$TEMP_DIR/customize.sh" << 'EOF'
#!/sbin/sh

ui_print "- Setting permissions"
set_perm_recursive $MODPATH/system 0 0 0755 0644
EOF

chmod 755 "$TEMP_DIR/customize.sh"

# Convert MP4 to bootanimation.zip
info_msg "Converting $MP4_FILE to bootanimation.zip..."

# First, extract video information
VIDEO_INFO=$(ffprobe -v error -select_streams v:0 -show_entries stream=width,height,duration -of csv=p=0 "$MP4_FILE")
WIDTH=$(echo $VIDEO_INFO | cut -d',' -f1)
HEIGHT=$(echo $VIDEO_INFO | cut -d',' -f2)
DURATION=$(echo $VIDEO_INFO | cut -d',' -f3)

# Create desc.txt for bootanimation.zip
DESC="${WIDTH} ${HEIGHT} 30"
DESC+=$'\np 1 0 part0'

# Create temporary structure for bootanimation
BOOTANIM_TEMP="bootanim_temp"
mkdir -p "$BOOTANIM_TEMP/part0"

# Extract frames from video
info_msg "Extracting frames from video..."
ffmpeg -i "$MP4_FILE" -vf "fps=30,scale=${WIDTH}:${HEIGHT}" -q:v 2 "$BOOTANIM_TEMP/part0/frame_%05d.jpg" 2>/dev/null

# Count frames
FRAME_COUNT=$(ls "$BOOTANIM_TEMP/part0/" | wc -l)

# Update desc.txt with actual count
echo "${WIDTH} ${HEIGHT} 30" > "$BOOTANIM_TEMP/desc.txt"
echo "p 1 $FRAME_COUNT part0" >> "$BOOTANIM_TEMP/desc.txt"

# Create bootanimation.zip
info_msg "Creating bootanimation.zip with $FRAME_COUNT frames..."
cd "$BOOTANIM_TEMP"
zip -0qr ../"$TEMP_DIR/system/product/media/bootanimation.zip" desc.txt part0/*
cd ..

# Move bootanimation.zip to correct module location
info_msg "Creating Magisk module ZIP file..."
cd "$TEMP_DIR"
zip -rq "../$FINAL_ZIP" .
cd ..

# Clean temporary files
info_msg "Cleaning temporary files..."
rm -rf "$TEMP_DIR"
rm -rf "$BOOTANIM_TEMP"

success_msg "Magisk module created successfully!"
success_msg "File: $FINAL_ZIP"
echo ""
info_msg "Installation instructions:"
echo "1. Copy $FINAL_ZIP to your phone"
echo "2. Open Magisk app"
echo "3. Go to Modules → Install from storage"
echo "4. Select $FINAL_ZIP"
echo "5. Reboot your device"
echo ""