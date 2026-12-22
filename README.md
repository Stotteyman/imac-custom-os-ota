# Custom OS Suite v3.4.0 — `iLearnOS` (Dea Vinci Co. Kids Learning OS) & `iMacOS` (Universal AI, Cast, Comms & MCP Desktop)

Built on official **Debian 13.8.0 ("Trixie") `amd64`** with Universal **Legacy MBR BIOS + 64-bit/32-bit UEFI + Apple-EFI Hybrid Boot** for **present-day Micro-PCs** (Intel N95/N100/N150, Celeron, AMD Ryzen/Athlon), **affordable / donated worldwide computers** (`2 GB+ RAM`, `16 GB+` storage, pre-SSE4.2 Core 2 Duo / Pentium / Atom), and **Mid-2010 Apple iMacs** (`iMac11,2` / `iMac11,3`).

- **`iLearnOS 3.4` (Dea Vinci Co. Kid-Safe Browser Gate + Real Bluetooth & USB Controller Fix + 20-Game Arcade):** Founded and designed by **Deanza McCullouch** (**Dea Vinci Co.** — *"That's another Good iDeaR™"*). Includes full `:5000 <-> :5055` streaming reverse-proxy & non-blocking hardware status, serialized BlueZ 5 D-Bus discovery with unnamed/pending-EIR device support, physical USB Xbox GIP & DirectInput controller permissions, strict OS-level DuckDuckGo / arbitrary browser popup blocking with PIN-gated **`🌐 Parent Browser [G]`** inside the Parent Menu, 20 Original Learning & Fun Games, Gather The Crown `v1.1.0`, and Verified Dolphin/RetroArch Emulators.
- **`iMacOS 3.4` (Universal Voice AI, Cast, Comms & MCP Desktop):** Clean lightweight Openbox desktop with `tint2` glass dock, OS-wide Xbox/gamepad control, fixed BlueZ BLE + USB `xpad`/GIP controller stack, Wi-Fi TV Casting, **YouTube Kids & Kodi**, offline/online Voice AI, Native `MCP` server host, Native **WhatsApp / FaceTime / iMessage / iCloud**, encrypted **OAuth 2.0** vault, and hardware thermal management.

---

## What's New in `v3.4.0` (Wireless OTA Update)

1. **Reliable Bluetooth Scanning, Discovery & Pairing:**
   - Eliminates `:5000` <-> `:5055` bridge-discovery poisoning by adding a full streaming `/api/*` + SSE reverse-proxy to `serve-local.js`, `< 15 ms` background-cached `/api/status` responses on `:5055`, strict hardware-bridge identity verification in `peripherals.js`, and 1-second live polling inside `DevicesAndCastModal`.
   - Serializes D-Bus access in `imac-bluez-agent.py`, removes per-scan `modprobe` / `hid2hci` stalls, restarts stuck discovery cleanly on Scan clicks, and stops hiding unpaired devices whose EIR name is still resolving.
2. **Plug-and-Play Physical USB Controller Detection & Permissions:**
   - Fixes the `xpad/new_id` GIP trap (`imac-usb-gip.py` no longer binds `ff:47:d0` Xbox One/Series controllers to legacy `xpad`), sets `0666` + `uaccess` permissions across `/dev/input/js*`, `/dev/input/event*`, and `/dev/hidraw*`, and supports DirectInput `BTN_JOYSTICK` (`0x120..0x12b`) USB HID pads.
3. **Kid-Safe DuckDuckGo Popup Lockdown + PIN-Gated Parent Browser:**
   - Blocks Chromium default DuckDuckGo popups, `KEY_HOMEPAGE` (`XF86HomePage`), `XF86Search`/`XF86WWW`, `Ctrl+T`/`Ctrl+N`/`F1`, tray popups (`nm-applet`/`udiskie`), and external `xdg-open` / `x-www-browser` / unapproved `chromium` launches via managed policies, Openbox bindings, MV3 tab confinement, and `/usr/local/bin/` guards.
   - Adds **`🌐 Parent Browser [G]`** inside the PIN-protected Parent Control Menu (`PIN 1234`), automatically re-locking Kids Mode as soon as the browser exits.

---

## Bootable ISOs (Hybrid BIOS MBR + 64-bit/32-bit UEFI + Apple-EFI)

| ISO Image | Use Case |
| :--- | :--- |
| **`iLearnOS-3.3-Universal-x86_64.iso`** | Dedicated Kid-Safe 4-World Console (`16 GB+` disk, `2 GB+` RAM, Micro-PCs, Laptops, Desktops, 2010 iMacs) |
| **`iMacOS-3.3-Universal-x86_64.iso`** | Lightweight Full Desktop with Voice AI, Xbox USB/BT, Wi-Fi Cast, YouTube Kids, Kodi, Emulators & MCP Hub |
| **`CustomOS-Dual-Installer-3.3-Universal-x86_64.iso`** | Dual-OS Installer USB letting you install either `iLearnOS 3.3` or `iMacOS 3.3` |

---

## Automatic Wireless Over-The-Air (OTA) Upgrades

- Machines on `v2.4.0`–`v3.3.0` automatically pull **`v3.4.0`** every **`5 minutes`** / on boot, or apply manually:
  - **Keyboard (`v3.2+`):** `Ctrl + Alt + Shift + P` -> type `1234` + `Enter` -> press `U`
  - **Gamepad:** Hold **`LB + RB + Start`** -> `1234` -> **`Apply Update`**
  - **Terminal (`iLearnOS`):** `sudo ilearn-update apply --yes`
  - **Terminal (`iMacOS`):** `sudo imac-update --apply`
  - **Live Patch Gather The Crown Only:** `sudo gtc-patch apply --yes` (or click **Live Patch** inside Games & Worlds)
