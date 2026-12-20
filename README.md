# Custom OS Suite v2.5.0 — `iLearnOS` (Dea Vinci Co. Kids Learning OS) & `iMacOS` (Voice AI, MCP & OAuth Desktop)

Built on official **Debian 13.8.0 ("Trixie") `amd64`** and verified across **64-bit UEFI (`OVMF`) + Intel `Nehalem` (`SSE4.2`)** and physical **Mid-2010 Intel iMac (`iMac11,2` / `iMac11,3`)** hardware.

- **`iLearnOS` (Kids Interactive Learning Console):** Turns the **`iLearn` (*Kid's Interactive Learning*)** educational suite created by **Dea Vinci Co.** into a dedicated, kid-safe, self-updating learning console with native **USB & Bluetooth Xbox / Gamepad screen control**, automatic **USB & Bluetooth headset switching**, **Wi-Fi Smart TV / HDMI screen casting**, warm neural voice narration, and hands-free **Voice Buddy** AI tutor.
- **`iMacOS` (General-Use AI Desktop):** Lightweight full-screen Openbox desktop with native OS-wide **USB Xbox / Gamepad mouse control**, offline/online **Voice AI**, Native **Model Context Protocol (`MCP`)** server host, and AES-256-GCM encrypted **OAuth 2.0** hub.

---

## What's New in Wireless OTA `v2.5.0`

1. **Native Plug-and-Play USB Xbox & Bluetooth Gamepad Screen Control (App + Voice Buddy + OS-Wide):**
   - **Plug in any USB Xbox controller (`Xbox 360`, `Xbox One`, `Xbox Series X|S`, `PowerA`, `PDP`, `8BitDo`, `Logitech`, `Hori`), PlayStation (`DualShock 4` / `DualSense`), Nintendo Switch (`Pro` / `Joy-Con`), or generic USB/Bluetooth gamepad** and control the screen immediately—no reboot or pairing wizard required for wired USB pads!
   - **Dual Screen-Control Modes in `iLearn` (`:5000`):**
     - **Full-Screen Analog Pointer Cursor:** Move the **Right Stick** anywhere on screen (or click **`L3` / `R3`** to use the **Left Stick** as a full-screen pointer everywhere; automatic in `Free Draw` & `Trace Letters`). Pointing at any card, game tile, piano key, dropdown, or button automatically highlights it with a glowing ring, and pressing **`A` (or `RT`)** selects, drags, paints, or traces directly under the pointer!
     - **2D Console Tile-Snap Navigation:** Press the **D-Pad** (or **Left Stick** in default grid mode) to snap the glowing highlight ring cleanly from button to button across all 12 activities, modals, and bottom navigation, and press **`A`** to select, **`B` (or Xbox Guide)** to go Back/Home, **`X`** to hear audio/prompts, **`Y`** to open **Voice Buddy**, **`LB` / `RB`** to switch games (or brush colors), **`View / Select`** for the Controllers/Headsets/Cast hub, and **`Menu / Start`** for Settings.
   - **Works Outside `iLearn` Too (`Voice Buddy` `:7770` & Native Linux `/dev/uinput` Mouse Daemon):**
     - **`Voice Buddy` (`:7770/?mode=kids`):** Supports analog screen cursor + D-Pad focus, **`A`** to talk/select, and **`B`** to jump right back to `iLearn`.
     - **OS-Level `/usr/local/sbin/imac-gamepad-mouse` (`imac-gamepad-mouse.service`):** Drives native Linux `/dev/uinput` mouse movement, Left-Click (`A`), Right-Click (`B`), Enter (`X`), and Scroll (`LB`/`RB`) across `iMacOS` desktop apps and `iLearnOS` external windows (`Movies`/`mpv`, `Parent Console`, `Audio`, `Bluetooth`), while yielding cleanly to Chromium kiosk on `iLearnOS` so buttons never double-click.
   - **Persistent Kernel Drivers & `udev` Rules:** Automatically loads `xpad`, `joydev`, `uinput`, `uhid`, `hid_playstation`, and `hid_nintendo` on every boot (`/etc/modules-load.d/ilearnos-controllers.conf`) with non-root `MODE="0666"` `evdev` + `joydev` hot-plug rules (`/etc/udev/rules.d/99-ilearnos-peripherals.rules`).
2. **Guaranteed Automatic Boot-Time Wireless OTA Updates (Triple-Layer):**
   - Automatically checks `https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/ilearnos/manifest.json` (with CDN cache-busting and atomic `flock` locking) and installs new updates **automatically whenever the machine loads up**:
     1. **`systemd` Boot Timer (`OnBootSec=12s` + every `15min`):** Waits up to 120 seconds for Wi-Fi DHCP/DNS readiness before checking and auto-applying.
     2. **NetworkManager Wi-Fi Hook (`/etc/NetworkManager/dispatcher.d/99-customos-ota`):** Checks 5 seconds after Wi-Fi connects or reconnects.
     3. **Desktop Load Autostart Hook (`/home/kids/.config/openbox/autostart`):** Runs `sudo -n /usr/local/bin/ilearn-update auto-boot` right after the `iLearn` screen loads up, clearing stale Service Worker caches (while preserving `Local Storage` kid profiles, stars, stickers, and learned words) and refreshing the kiosk live!
3. **Plug-and-Play USB & Bluetooth Headsets + Multi-Screen TV Casting:**
   - Automatic speaker + microphone hot-plug switching (`WebAudio`/`HTMLAudio` `setSinkId` + PipeWire/WirePlumber) with a **Kid-Safe 75% Ear Volume Cap**, plus one-tap **Wi-Fi Smart TV / Tablet Live Cast** (`http://<iMac-IP>:5055/cast` with offline SVG QR code) and **HDMI / Mini-DisplayPort TV Mirroring**.

---

## Automatic Upgrade on Your Existing iMac

- **If your iMac is already on `v2.4.0`:** Simply **turn on or reboot the iMac** (or reconnect Wi-Fi)—its boot-time auto-updater will automatically pull **`v2.5.0`** and refresh the screen live!
- **To trigger immediately without waiting:** Press **`Ctrl + Alt + Shift + P`** -> PIN **`1234`** -> **`OTA-Apply`** (or run `sudo ilearn-update apply --yes`).
- **Universal One-Line Bootstrap / Repair (from any older v2.0–v2.3 install):**
  ```bash
  curl -fsSL https://is.gd/ilearnfix | bash
  ```

---

## Xbox & Gamepad Quick Reference

| Control | Xbox / 8BitDo / XInput | PlayStation | Nintendo Switch | Action |
| :--- | :--- | :--- | :--- | :--- |
| **Select / Tap / Paint** | **`A`** (or **`RT`**) | **`✕`** (or **`R2`**) | **`A`** (or **`ZR`**) | Click highlighted/pointed button, flip card, place puzzle piece, or hold to paint & trace |
| **Back / Home** | **`B`** (or **Xbox Guide**) | **`○`** | **`B`** | Close modal, return to `iLearn` Home (or exit Voice Buddy back to `iLearn`) |
| **Screen Pointer Cursor** | **Right Stick** *(or click **L3/R3** for Left Stick)* | **Right Stick** | **Right Stick** | Smooth 60-FPS on-screen pointer cursor across the entire screen |
| **Tile-Snap Highlight** | **D-Pad** / **Left Stick** | **D-Pad** / **Left Stick** | **D-Pad** / **Left Stick** | Snap glowing focus ring between cards, buttons, puzzle slots & piano keys |
| **Hear / Activity Action** | **`X`** | **`□`** | **`Y`** | Speak prompt aloud, play song, read sentence, or toggle eraser |
| **Voice Buddy / Secondary** | **`Y`** | **`△`** | **`X`** | Open **🎤 Voice Buddy** AI tutor (or undo/spell inside word games) |
| **Switch Activity / Color** | **`LB` / `RB`** | **`L1` / `R1`** | **`L` / `R`** | Previous / Next game (or brush colors in Draw & Trace; scroll in OS apps) |
| **Controllers, Headsets & Cast** | **`View` (Select)** | **`Share`** | **`Minus (-)`** | Open Controllers, Bluetooth Pairing, Headsets & TV Cast Hub |
| **Settings & Kid Profiles** | **`Menu` (Start)** | **`Options`** | **`Plus (+)`** | Open Settings & Kid Profiles |
