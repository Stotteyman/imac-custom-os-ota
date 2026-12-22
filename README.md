# Custom OS Suite v3.5.0 — `iLearnOS` (Dea Vinci Co. Kids Learning OS) & `iMacOS` (Universal AI, Cast, Comms & MCP Desktop)

Built on official **Debian 13.8.0 ("Trixie") `amd64`** with Universal **Legacy MBR BIOS + 64-bit/32-bit UEFI + Apple-EFI Hybrid Boot** for **present-day Micro-PCs** (Intel N95/N100/N150, Celeron, AMD Ryzen/Athlon), **affordable / donated worldwide computers** (`2 GB+ RAM`, `16 GB+` storage, pre-SSE4.2 Core 2 Duo / Pentium / Atom), and **Mid-2010 Apple iMacs** (`iMac11,2` / `iMac11,3`).

- **`iLearnOS 3.5` (Dea Vinci Co. Win+K Miracast + Active-LE Xbox BT + Auto-Power USB + `100+ FPS` Engine + QR PiP Calls):** Founded and designed by **Deanza McCullouch** (**Dea Vinci Co.** — *"That's another Good iDeaR™"*). Delivers **Windows `Win + K` equivalent Miracast Wi-Fi Direct / MS-MICE LAN casting** (`imac-miracast.py` `:5059`), **Active BLE-first BlueZ 5 controller discovery & pairing** (`imac-bluez-agent.py` `:5057`), **automatic USB 5V VBUS power-on & Xbox GIP wake on plug-in** (`imac-usb-gip.py` `:5058`, `99-ilearnos-peripherals.rules`, Guide LED Solid White + rumble pulse), **`100+ FPS`** performance across the `125 Hz` controller cursor, 20-game Arcade, CameraPlay, and **`Gather The Crown v1.2.0`** (even on `2560x1440` CPU SwiftShader), plus **persistent QR setup for FaceTime & YouTube Kids** and **pinned always-on-top background calls/videos**.
- **`iMacOS 3.5` (Universal Voice AI, Cast, Comms & MCP Desktop):** Clean lightweight Openbox desktop with `tint2` glass dock, `Super+K` / `Win+K` wireless display switcher, `125 Hz` OS-wide Xbox/gamepad control, fixed BlueZ BLE + automatic-power USB GIP/X360/HID controller stack, Wi-Fi TV & Miracast Casting, **YouTube Kids & Kodi**, offline/online Voice AI, Native `MCP` server host, Native **WhatsApp / FaceTime / iMessage / iCloud**, encrypted **OAuth 2.0** vault, and hardware thermal management.

---

## What's New in `v3.5.0` (Wireless OTA Update)

1. **`100+ FPS` Optimization & `Gather The Crown v1.2.0` (`gtc-v1.2.0`):**
   - Unlocks Chromium's 60 Hz compositor/swap limit (`--disable-frame-rate-limit --disable-gpu-vsync` in `launch-ilearn.sh`), upgrades `imac-gamepad-mouse.py` & SSE bridge polling to `125 Hz` (`8 ms`), uses `4.2 ms` beat-free active pacing in 2D canvas arcade (`DinoDash`) & `CameraPlay`, and eliminates React DOM churn (`overlay-only` FPS throttling).
   - Overhauls `Gather The Crown v1.2.0` with automatic software-GL (`SwiftShader`) detection, `MeshLambertMaterial` conversion, adaptive internal scaling down to `0.14`, rigid static prop merging (`mergeStaticWorldProps`), low-poly foliage/spider/world cell geometry + `48x48` spatial culling, keeping full `camera.far = 400`, animations, and colliders at `100+ FPS`.
2. **Automatic USB Controller 5V Power-On & Forceful Connect (`imac-usb-gip.py` `:5058`, `99-ilearnos-peripherals.rules`):**
   - Keeps USB controller ports awake (`power/control=on`, `autosuspend=-1`, USB hub wakeup enabled) on plug-in, unbinds `xpad` from physical Xbox One/Series GIP (`ff:47:d0` `inum == 0`), drives GIP `0x04` metadata + `0x03` power + `0x05` Power-On + `0x0A` Solid White Guide LED + wake rumble, wakes USB X360/DirectInput HID pads, triggers `:5058/hotplug` -> `:5055/api/usb/hotplug-notify`, and surfaces the live toast `🎮 USB Controller Powered On & Connected`.
3. **Native Windows `Win + K` Miracast + Active BLE-First Bluetooth Xbox Discovery:**
   - Adds native Wi-Fi Direct / MS-MICE Miracast casting (`imac-miracast.py` `:5059`), Chromecast WebM streaming, and global `Super+K` / `Win+K` shortcut alongside `btmgmt` LE/SC/SSP bring-up, `le+bredr` scanning, Xbox BLE/HID mapping, and `0` DOCTYPE JSON-only `/api/*` error guarantees.
4. **Persistent QR FaceTime / YouTube Kids Setup & Pinned Always-On-Top Calls/Videos:**
   - Lets children keep playing learning modules or games while voice/video calls or movies stay running in the background or pinned in a live `customos-window-pip.py` floating PiP overlay, with QR-code setup links for persistent FaceTime and YouTube Kids sign-in.

---

## Bootable ISOs (Hybrid BIOS MBR + 64-bit/32-bit UEFI + Apple-EFI)

| ISO Image | Use Case |
| :--- | :--- |
| **`iLearnOS-3.3-Universal-x86_64.iso`** | Dedicated Kid-Safe 4-World Console (`16 GB+` disk, `2 GB+` RAM, Micro-PCs, Laptops, Desktops, 2010 iMacs) |
| **`iMacOS-3.3-Universal-x86_64.iso`** | Lightweight Full Desktop with Voice AI, Xbox USB/BT, Wi-Fi Cast, YouTube Kids, Kodi, Emulators & MCP Hub |
| **`CustomOS-Dual-Installer-3.3-Universal-x86_64.iso`** | Dual-OS Installer USB letting you install either `iLearnOS 3.3` or `iMacOS 3.3` |

---

## Automatic Wireless Over-The-Air (OTA) Upgrades

- Machines on `v2.4.0`–`v3.4.0` automatically pull **`v3.5.0`** every **`5 minutes`** / on boot, or apply manually:
  - **Keyboard (`v3.2+`):** `Ctrl + Alt + Shift + P` -> type `1234` + `Enter` -> press `U`
  - **Gamepad:** Hold **`LB + RB + Start`** -> `1234` -> **`Apply Update`**
  - **Terminal (`iLearnOS`):** `sudo ilearn-update apply --yes`
  - **Terminal (`iMacOS`):** `sudo imac-update --apply`
  - **Live Patch Gather The Crown Only:** `sudo gtc-patch apply --yes` (or click **Live Patch** inside Games & Worlds)
