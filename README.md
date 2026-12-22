# Custom OS Suite v3.1.0 — `iLearnOS` (Dea Vinci Co. Kids Learning OS) & `iMacOS` (Universal AI, Cast, Comms & MCP Desktop)

Built on official **Debian 13.8.0 ("Trixie") `amd64`** with Universal **Legacy MBR BIOS + 64-bit/32-bit UEFI + Apple-EFI Hybrid Boot** for **present-day Micro-PCs** (Intel N95/N100/N150, Celeron, AMD Ryzen/Athlon), **affordable / donated worldwide computers** (`2 GB+ RAM`, `16 GB+` storage, pre-SSE4.2 Core 2 Duo / Pentium / Atom), and **Mid-2010 Apple iMacs** (`iMac11,2` / `iMac11,3`).

- **`iLearnOS 3.1` (Kids Interactive Learning Console):** Founded and designed by **Deanza McCullouch** (**Dea Vinci Co.** — *"That's another Good iDeaR™"*). Dedicated, kid-safe learning OS with **15 learning & interactive games** (including **Camera Play** and **Voice Arcade**), **9 full languages including Hebrew (`עברית`) RTL**, **Direct BlueZ Bluetooth Controller Pairing**, **Wi-Fi Smart TV/Monitor Casting**, **Persistent YouTube Kids + Glitch-Free Kodi with Full Controller Control**, **Native WhatsApp & Apple FaceTime/iMessage/iCloud Hub**, and **Deep Branded Boot**.
- **`iMacOS 3.1` (Universal Voice AI, Cast, Comms & MCP Desktop):** Clean lightweight Openbox desktop with `tint2` glass dock, OS-wide per-app gamepad mouse/10-foot control, Direct BlueZ Bluetooth daemon, Wi-Fi TV Casting, **YouTube Kids & Kodi** desktop/dock launchers, offline/online Voice AI, Native `MCP` server host, Native **WhatsApp / FaceTime / iMessage / iCloud**, encrypted **OAuth 2.0** vault, and hardware thermal management.

---

## What's New in `v3.1.0` (Wireless OTA & Universal ISOs)

1. **Bulletproof Bluetooth & USB Controller Pairing / Detection (`imac-bluez-agent.service`):**
   - Direct BlueZ 5 D-Bus `org.bluez.Agent1` pairing daemon (`127.0.0.1:5057`) with automatic SSP passkey confirmation, multi-adapter support (`hci0`/`hci1`), Classic + BLE classification, live `1.5s` UI scan, `Auto-Pair` toggle, `🗑️ Forget` stale bond recovery, kernel `hid_microsoft` + `ff_memless` modules, evdev `/dev/input/event*` gamepad fallback, and strict filtering of `applesmc` and virtual pointer self-nodes (`1209:2500`).
2. **Wi-Fi Monitor / Smart TV Discovery & Active Screen Casting:**
   - Automatic LAN scan across SSDP/UPnP DLNA TVs (`239.255.255.250:1900`), Chromecast & AirPlay (`avahi-browse` / UDP mDNS), CustomOS receivers, and `xrandr` HDMI/DisplayPort monitors, plus 1-click **Cast Now** pushing `/api/cast/live.ts` (MPEG-TS) or `/api/cast/live.mjpeg` directly from X11.
3. **Glitch-Free Kodi & Built-In Persistent YouTube Kids + Universal Controller Control:**
   - **`launch-kodi.sh`:** Seeds `advancedsettings.xml` (`<splash>false</splash>`, `<algorithmdirtyregions>3</algorithmdirtyregions>`, `<vsync>2</vsync>`) and `guisettings.xml` (`input.enablejoystick = false`), applies `LIBGL_DRI3_DISABLE=1` when `nomodeset`/no DRI render node is present, masks app switching with `feh` splash curtain, and maps D-Pad/`A`/`B`/`X`/`Y`/`LB`/`RB` to native 10-foot Kodi keys (`media10ft`).
   - **`launch-youtube-kids.sh`:** Stores parent sign-in session persistently in `~/.config/customos-youtubekids` (`--password-store=basic`) with `customos-comms-ext`, saved parent email hint in the **5-Tab Comms & Media Hub**, and `pointer_hybrid` gamepad navigation across YouTube Kids, WhatsApp, FaceTime, iMessage, iCloud, and Desktop (`Select+Start` or Guide cleanly returns to `iLearn`).
4. **Interactive Camera Games & Voice Arcade + Speech Learning Controls:**
   - **Camera Play (`CameraPlay.jsx`):** Local mirrored webcam motion tracking (plus Demo/Controller/Touch fallback) across **Bubble Pop**, **Catch Treats**, and **Freeze Dance**.
   - **Voice Arcade (`VoiceGames.jsx`):** Live mic **Voice Rocket**, **Magic Word**, and **Parrot Echo** (Normal / Chipmunk / Giant speed playback), plus `🎤 Say It!` speech practice inside **Language Academy**, **Sight Words**, and **Easy Math**.
5. **Controller-Activated Parent Menu & Numbers-Only On-Screen Keypad (OSK):**
   - Hold **`LB + RB + Start`** (`0.35s–0.45s`) on any connected USB/Bluetooth controller (or press **`Ctrl + Alt + Shift + P`** or open **Settings -> Parent Menu**) from **any** screen or app (`iLearn`, Kodi, YouTube Kids, WhatsApp) to open the **Parent Menu Lock** (default numeric keycode **`1234`**, `0–9` digits only via the on-screen keypad, D-Pad + `A`, `X` = Backspace, `Y` = Unlock, `B` = Close).
   - Once unlocked, trigger **Check OTA Update**, **Apply OTA Update**, **Change Numeric Keycode**, **Bluetooth / Wi-Fi TV Cast**, **Wi-Fi Manager**, **Audio**, **YouTube Kids**, **Kodi**, **AI/MCP Hub**, or **Terminal** without needing a physical keyboard.

---

## Bootable ISOs (Hybrid BIOS MBR + 64-bit/32-bit UEFI + Apple-EFI)

| ISO Image | Use Case |
| :--- | :--- |
| **`iLearnOS-3.1-Universal-x86_64.iso`** | Dedicated Kid-Safe Learning OS (`16 GB+` SSD/eMMC/NVMe/HDD, `2 GB+` RAM, Micro-PCs, Laptops, Desktops, 2010 iMacs) |
| **`iMacOS-3.1-Universal-x86_64.iso`** | Lightweight Full Desktop with Voice AI, Wi-Fi Cast, YouTube Kids, Kodi, Comms & Native MCP Hub |
| **`CustomOS-Dual-Installer-3.1-Universal-x86_64.iso`** | Dual-OS Installer USB letting you install either `iLearnOS 3.1` or `iMacOS 3.1` |

- Default boot options use **Universal Native KMS** (`Main Language Picker` -> `Wi-Fi Picker` -> `Auto Disk`).
- Dedicated **2010 Apple iMac / Safe Graphics Mode** entries remain right on the boot menu for Apple EFI GOP `simpledrm` displays.

---

## Automatic Wireless Over-The-Air (OTA) Upgrades

- Any machine on `v2.4.0`–`v3.0.0` updates automatically to **`v3.1.0`** on boot or Wi-Fi connection (using strict semver upgrade comparison so newer versions never downgrade), or run manually:
  - Gamepad Combo: Hold **`LB + RB + Start`** -> Numbers-Only OSK **`1234`** -> **`Check Updates` / `Apply Update`**
  - Kiosk Shortcut: **`Ctrl + Alt + Shift + P`** -> Numbers-Only OSK **`1234`** -> **`Apply Update`**
  - Terminal (`iLearnOS`): `sudo ilearn-update apply --yes`
  - Terminal (`iMacOS`): `sudo imac-update --apply`
