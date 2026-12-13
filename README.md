<div align="center">

# ✦ Hypr Lyne Dots ✦

*Minimalist & Tactile Arch Linux Wayland Environment*

[![OS](https://img.shields.io/badge/OS-Arch%20Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)](https://archlinux.org/)
[![Compositor](https://img.shields.io/badge/Compositor-Hyprland-58E1FF?style=for-the-badge&logo=wayland&logoColor=black)](https://hyprland.org/)
[![License](https://img.shields.io/badge/License-MIT-a6e3a1?style=for-the-badge)](LICENSE)

</div>

---

## 🌌 Overview

**Hypr Lyne Dots** adalah konfigurasi desktop personal berbasis **Arch Linux** dan **Hyprland**, dibangun di atas fondasi **[`caioax/lyne-dots`](https://github.com/caioax/lyne-dots)** yang telah disesuaikan untuk pengalaman visual yang bersih, responsif, dan ringan di perangkat **ASUS VivoBook E410KA** (`ArchTempest`).

Fokus utama dari setup ini adalah keseimbangan antara estetika modern Wayland, animasi jendela yang halus, dan efisiensi penggunaan sumber daya untuk kebutuhan pengembangan perangkat lunak sehari-hari.

---

## 🖼️ Preview

<div align="center">

### Desktop & System Info
![Desktop Preview](previews/desktop.png)

### Overview & Weather Dashboard
![Dashboard Preview](previews/dashboard.png)

### Control Center
![Control Center Preview](previews/control-center.png)

### App Launcher
![Launcher Preview](previews/launcher.png)

</div>

---

## 📂 Repository Structure

```text
hypr-lyne-dots/
├── .config/
│   ├── hypr/          # Konfigurasi inti compositor, layout, & aturan jendela
│   ├── quickshell/    # Antarmuka bar, launcher, & kontrol sistem Wayland
│   ├── fish/          # Konfigurasi shell interaktif
│   ├── kitty/         # Tampilan & tipografi terminal
│   ├── fastfetch/     # Profil ringkas informasi sistem
│   └── btop/          # Tema pemantauan sumber daya
├── previews/          # Dokumentasi tangkapan layar desktop
└── pkglist.txt        # Daftar paket sistem Arch Linux
```

---

## 🚀 Quick Setup

1. **Clone repositori ini:**
   ```bash
   git clone git@github.com:fadhilahfausta26-bit/hypr-lyne-dots.git
   cd hypr-lyne-dots
   ```

2. **Salin konfigurasi ke direktori pengguna:**
   ```bash
   cp -r .config/* ~/.config/
   ```

3. **Muat ulang sesi compositor:**
   ```bash
   hyprctl reload
   ```

---

## 🙏 Credits & Acknowledgments

* **[caioax/lyne-dots](https://github.com/caioax/lyne-dots)** — Fondasi utama arsitektur konfigurasi Lua Hyprland dan antarmuka Quickshell yang menjadi basis dari setup ini.
* **Arch Linux & Hyprland Community** — Dokumentasi serta inspirasi tata letak Wayland.

---

<div align="center">
  <sub>Crafted on <b>ArchTempest</b> · Yogyakarta</sub>
</div>
