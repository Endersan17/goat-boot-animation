# 🐐 Goat Boot Animation 
Goat Boot Animation is a Linux tool that converts MP4 videos into Android boot animations packaged as Magisk modules. It automatically extracts frames, builds bootanimation.zip, and generates a ready-to-install module with no manual configuration required.

---

[![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)](https://github.com/yourusername/goat-boot-animation)
[![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://github.com/yourusername/goat-boot-animation)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

**Create custom boot animations for Magisk from MP4 videos with this easy-to-use tool!**

---

 ⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣳⣶⡀
 ⢘⣿⠛⠛⠛⠛⠛⠚⠛⠛⠛⠛⢻⡇
 ⢸⣽⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇
 ⠈⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇
 ⢰⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇
 ⢸⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇   -------------------
 ⢸⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇<||GOAT BOOT ANIMATION|
 ⢸⣹⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇   -------------------
 ⢸⣽⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⡇
 ⢸⣸⣠⣀⢀⣄⠀⡤⠤⣄⡤⢄⣿⡇
 ⢸⢿⠑⠷⠋⠻⠿⠣⠤⠏⠓⠚⢙⡇
 ⢸⡎⣴⣶⣶⣾⠷⠿⢗⣔⣶⣶⣾⡇
 ⠀⠙⠿⠿⠿⠿⠿⠿⠽⠿⠿⠿⠟⠁


## ✨ Features

- 🎥 **Convert MP4 videos** to Android boot animations
- 🧩 **Generate Magisk modules** automatically
- 🔧 **Automatic dependency checking**
- ⚡ **Fast frame extraction** with FFmpeg
- 📱 **Compatible** with all Magisk versions
- 🧹 **Automatic cleanup** of temporary files

---

# Support Operating System
### Linux
-for now only works in linux systems but If you'd like to contribute to the Windows version, I'd appreciate it 
-any linux distro

# 📋 Requirements and dependencies

## Dependencies
- `ffmpeg` (video processing)
- `zip` (archive creation)
- Will you have a problems with installing dependencies please install manually

## Android Device:
- Root access
- [Magisk](https://github.com/topjohnwu/Magisk) installed

---

# 🚀 Quick Start

## Linux Users:
```bash
### Option 1 (recomended)
-Download goatbootanimation.zip file from [Releases](../../releases)
-Extract goatbootaniamtion.zip

# Option 2 (clone repository)

## Clone the repository
git clone https://github.com/yourusername/goat-boot-animation.git
cd goat-boot-animation
-Extract goatbootanimation.zip

---

## 📁 Project Structure

```
goat-boot-animation/
├── goatbootanimation.py         #Script made in python
│   
├── Scripts/
│   └── goat_animation_linux.sh  # Linux bash script will transform the video.mp4 a module.zip
|   └── linux_dependencies.sh    # Linux bash script for check dependencies
├── modules_and_videos_example/  # Example videos and modules 
│   ├── sigmaboot/         
|   |   └──sigmabootanimation.mp4
|   |   └──sigmabootanimation.zip
│   └── waguriboot/        
|       └──waguribootanimation.mp4
|       └──waguribootanimation.zip
├── README.md                    
└── LICENSE                      # MIT License
```

---

## 🎮 Usage Guide

### Step 1: Prepare Your Video
- Format: MP4
- Resolution: 1080x1920 and 720-1080p(recommended)
- Duration: 5-10 seconds
- File name: `input.mp4` (or specify custom name)

### Step 2: Run the Creator
#### Linux:
```bash
## Option 1 (easy mode)
-Copy your video to:
```
scripts/
```
-Run the script
```
python3 goatbootanimation.py
```
-Follow the on-screen instructions

# Option2 (Command-line mode)
- Go for folder
```
scripts/
```
-execute this comand with you prefs
```
bash goat_animation.sh {videoname.mp4} {name module magisk for create}
```

### Step 3: Install on Android
1. Copy the generated `.zip` file to your phone
2. Open Magisk app
3. Go to **Modules** → **Install from storage**
4. Select the zip file
5. Reboot your device

---

---

##  How It Works (Simple Explanation)

This tool converts an **MP4 video** into a **Magisk boot animation module** automatically.
You don’t need to manually edit files or understand Android internals — the script handles everything for you.

Below is a simple explanation of what the script does step by step.

---

###  Input & Checks

* You provide:

  * An MP4 video
  * (Optional) A name for the Magisk module
* The script checks:

  * If the video file exists
  * If required tools are installed (`ffmpeg`, `ffprobe`, `zip`)

If something is missing, the script stops and shows an error message.

---

### Video Analysis

* The script reads the video resolution (width and height)
* This ensures the boot animation matches the screen size
* A safe default of **30 FPS** is used for smooth playback on most devices

---

### Frame Extraction

* The MP4 video is split into image frames
* Frames are saved as high-quality `.jpg` images
* Aspect ratio is preserved to avoid distortion
* All frames are stored in a standard Android folder (`part0/`)

---

### Boot Animation Creation

* A `desc.txt` file is generated automatically
* This file tells Android:

  * Screen size
  * Frame rate
  * How to play the animation
* Frames + `desc.txt` are packed into `bootanimation.zip`

This zip is now a valid Android boot animation.

---

###  Magisk Module Generation

The script creates a complete **Magisk module structure**, including:

* Module information (`module.prop`)
* Installation scripts
* Correct system paths for boot animations

The boot animation is copied to:

* `/system/media`
* `/system/product/media`

This ensures compatibility with most Android devices.

---

### Final Packaging

* Everything is compressed into a single `.zip` file
* This file can be installed directly from the Magisk app
* The module is ready to use after reboot

---

### Automatic Cleanup

* Temporary files are deleted automatically
* Only the final Magisk module remains
* Your system stays clean and safe

---

## Why This Approach?

* ✔ No manual file editing
* ✔ Safe and non-destructive
* ✔ Works on any Linux distribution
* ✔ Compatible with all Magisk versions
* ✔ Beginner-friendly and automated

---


---

## 🤝 Contributing

We welcome contributions! Here's how:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/AmazingFeature`)
3. **Commit** your changes (`git commit -m 'Add AmazingFeature'`)
4. **Push** to the branch (`git push origin feature/AmazingFeature`)
5. **Open** a Pull Request

### Development Setup:
```bash
# Clone the repository
git clone https://github.com/yourusername/goat-boot-animation.git

# Navigate to project directory
cd goat-boot-animation

# Test Linux version
chmod +x linux/goat_animation_linux.sh
./linux/goat_animation_linux.sh
```
bash goat_animation_linux
---
## Please, if you can, contribute by creating the Windows version

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

```
---

## 🙏 Acknowledgments

- **FFmpeg Team** for the amazing multimedia framework
- **John Wu** for Magisk
- **The Android modding community** for inspiration
- **IA Deepseek** for fixing the code when it had errors

---

## 📞 Support

Having issues? Here's how to get help:

1. **Check** the [Troubleshooting](#-troubleshooting) section
2. **Search** existing [Issues](../../issues)
3. **Create** a new issue with:
   - Detailed description
   - Steps to reproduce
   - Expected vs actual behavior
   - Screenshots if applicable

### Current Version: v1.0
- Basic MP4 to boot animation conversion
- Linux Version
- Magisk module generation

---



<div align="center">

### Made with by Endersan17

*If this tool helped you, consider giving it a ⭐!*

[⬆ Back to Top](#-goat-boot-animation)

</div>
