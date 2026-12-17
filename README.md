# Custom OS Suite v2.4.0 — `iLearnOS` (Dea Vinci Co. Kids Learning OS) & `iMacOS` (Voice AI, MCP & OAuth Desktop)

Built on official **Debian 13.8.0 ("Trixie") `amd64`** and verified in **64-bit UEFI (`OVMF`) + Intel `Nehalem` (`SSE4.2`)** environments as well as physical **Mid-2010 Intel iMac (`iMac11,2` / `iMac11,3`)** hardware.

- **`iLearnOS` (Kids Interactive Learning Console):** Turns the **`iLearn` (`Kid's Interactive Learning`)** educational suite created by **Dea Vinci Co.** into a dedicated, kid-safe, self-updating learning appliance with neural voice narration, hands-free Voice Buddy AI tutor, zero-scroll device-adaptive responsive UI, and PIN-protected Parent Console.
- **`iMacOS` (General-Use AI Desktop):** Full lightweight Openbox desktop with baked-in offline/online Voice AI, Native Model Context Protocol (`MCP`) server host, and AES-256-GCM encrypted OAuth 2.0 hub for Google, GitHub, and AI providers.

---

## What's New in Wireless OTA `v2.4.0`

1. **Automatic Boot-Time & Wi-Fi Reconnect Wireless OTA Updates:**
   - Both **`iLearnOS`** (`ilearn-update.timer`, `OnBootSec=15s`) and **`iMacOS`** (`imacos-ota.timer`, `OnBootSec=18s`) now automatically check for and apply SHA-256-verified wireless updates **every time the computer boots up**, **5 seconds after Wi-Fi connects/reconnects** (`/etc/NetworkManager/dispatcher.d/99-customos-ota`), and **every 30 minutes** in the background.
   - When an update applies on `iLearnOS`, stale Service Worker HTTP caches are cleared automatically (preserving `Local Storage` kid profiles, stars, stickers, and learned sight words) and the live kiosk refreshes seamlessly without requiring a reboot.
2. **Device-Adaptive Zero-Scroll Viewport Fit (`iLearn` App v2.4.0):**
   - Original **Dea Vinci Co.** visual design, colors, artwork, and activities preserved 100% intact while eliminating extra vertical/horizontal scrolling across every screen size (`1024x768`, `1366x768`, `1920x1080`, `2560x1440`, and tablets):
     - Shell locked to `100dvh` with a non-overlapping flex footer navigation bar and visible **Dea Vinci Co.** branding badge.
     - **Home:** Responsive `4x3` widescreen activity grid (`grid-cols-2 sm:grid-cols-3 md:grid-cols-4`).
     - **Picture Puzzle:** Automatic side-by-side **Board + Piece Tray** layout on landscape/widescreen displays with viewport-scaled piece dimensions (`2x2`, `3x3`, `4x4`).
     - **Free Draw & Trace Letters:** Viewport-measured canvas height (`availH`) that fits cleanly above the navigation bar on `1080p`/`1440p` monitors and preserves drawings across window resizes.
     - **Matching Game & Music Piano:** Viewport-computed card dimensions (up to `5x4` 20-card Challenge mode) and dynamic 2-octave piano key scaling.
3. **Gameplay Logic, Audio Timing & Persistence Polish:**
   - **Easy Math:** Accurate visual manipulative icons all the way up to `20` in Hard mode (`11–20`), plus natural spoken operator phrasing (`"plus"`, `"minus"`).
   - **Trace Letters:** Offscreen glyph-mask pixel hit verification with generous bounding boxes for narrow characters (`I`, `1`).
   - **Cross-Reboot Persistence:** Active kid profile & difficulty (`klp_config_v1`), learned sight words (`klp_sight_learned_v1`), star count (`klp_stars_v1`), and accounts (`klp_accounts_v3`) all persist cleanly across restarts and OTA updates.
4. **Cool, Quiet Hardware & Fast Neural Voice AI (Carried Forward from `v2.3.0`):**
   - Proactive 3-fan AppleSMC thermal daemon (`imac-thermal-guard`) monitoring Radeon GPU diode, PSU, HDD, and CPU sensors (`40°C–62°C` ramp), lightweight `--disable-gpu --disable-software-rasterizer` Chromium flags (zero `llvmpipe` CPU spikes), warm `Piper` `en_US-amy-low` ONNX Neural TTS (`1.6 ms` cached / `64 ms` live), and hands-free auto-VAD `Whisper` speech recognition (`~1.0 s`).

---

## One-Step Upgrade to `v2.4.0` on an Existing `iLearnOS` iMac

If your iMac is currently on `v2.3.0`, pull `v2.4.0` **one time** to activate automatic boot-time updates permanently:
- **From the `iLearnOS` Screen:** Press **`Ctrl + Alt + Shift + P`** -> enter Parent PIN **`1234`** -> select **`OTA-Apply`** (or **`Update`**).
- **Or in Terminal:**
  ```bash
  sudo ilearn-update apply --yes
  ```
- **Universal One-Line Repair / Bootstrap (from any older v2.0–v2.2 install):**
  ```bash
  curl -fsSL https://is.gd/ilearnfix | bash
  ```
Once `v2.4.0` is installed, **all future updates (`v2.5.0+`) download and apply automatically whenever the iMac boots up!**

---

## Fresh Clean Install From the 16 GB Dual-OS Bootable USB Drive

1. Plug the **Dual-OS v2.2+ Bootable USB drive** and a wired **USB keyboard + mouse** into the rear USB ports of the Mid-2010 iMac.
2. Hold **`Left Alt` (`Option`)** immediately at the startup chime -> select **`EFI Boot`** -> press **`Enter`**.
3. Choose your operating system on the **Stotteyman Custom OS Suite** boot menu:
   - **`1`** -> **Install `iLearnOS` — Kids Learning & Voice AI Console (Pick Wi-Fi + Guided Install)**
   - **`2`** -> **Install `iMacOS` — Voice AI, MCP & OAuth Desktop (Pick Wi-Fi + Guided Install)**
   - **`3` / `4`** -> **Custom Disk Partitioning / Dual-Boot Mode**
4. Select your Wi-Fi network and enter your WPA/WPA2 password during setup. On first boot after installation completes, the automatic boot-time OTA service immediately pulls the latest wireless release (`v2.4.0+`) over Wi-Fi!

---

## Quick Reference — Logins & Keyboard Shortcuts

### `iLearnOS` (Kids Learning Console)
- **Kids Session:** Auto-login (`kids`), locked full-screen kiosk (no open web browser).
- **`🎤 Voice Buddy` Button (or `Win + 5`):** Kid-safe hands-free Voice Tutor.
- **`Win + 1`:** Return to `iLearn` Learning Console (`http://127.0.0.1:5000`).
- **`Win + 2`:** Kid-safe Local Movies Library (`/home/kids/Media/Movies` / `\\ilearnos\Movies`).
- **`Ctrl + Alt + Shift + P`** (Parent PIN: **`1234`**, Linux admin user: `parent` / `ilearn-parent`):
  - `OTA-Apply` / `OTA-Check` / `Update`, `Wi-Fi`, `AI-Hub` (`http://127.0.0.1:7770`), `Volume`, `Movies`, `Backup`, `PIN`, `Terminal`, `Reboot`, `Poweroff`.

### `iMacOS` (General-Use AI Desktop)
- **Desktop Login:** `imac` / `imacos-setup-change-me`
- **`Win + Space`:** Voice AI & Chat Assistant (`http://127.0.0.1:7770/?tab=voice`)
- **`Win + M`:** Native MCP Server Manager & Encrypted Google/GitHub/AI OAuth Hub (`http://127.0.0.1:7770`)
- **`Win + T`:** Terminal (`imacos-ai`, `sudo imac-update --now`, `sudo imac-update --status`)

---

## Live Wireless OTA Feed & Documentation Index

- **Live OTA Repository:** `https://github.com/Stotteyman/imac-custom-os-ota`
- **`iLearnOS` Manifest:** `https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/ilearnos/manifest.json`
- **`iMacOS` Manifest:** `https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/imacos/manifest.json`
- **Detailed Guides (in `docs/` and Google Drive):**
  - `iLearnOS-v2.4-Architecture-and-Parent-Admin-Guide.md`
  - `iLearn-App-v2.4-Responsive-UI-Audio-and-Gameplay-Guide.md`
  - `iMacOS-v2.4-Desktop-Voice-AI-MCP-and-OAuth-Guide.md`
