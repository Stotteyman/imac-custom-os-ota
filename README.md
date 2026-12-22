# Custom OS Suite v3.2.0 — `iLearnOS` (Dea Vinci Co. Kids Learning OS) & `iMacOS` (Universal AI, Cast, Comms & MCP Desktop)

Built on official **Debian 13.8.0 ("Trixie") `amd64`** with Universal **Legacy MBR BIOS + 64-bit/32-bit UEFI + Apple-EFI Hybrid Boot** for **present-day Micro-PCs** (Intel N95/N100/N150, Celeron, AMD Ryzen/Athlon), **affordable / donated worldwide computers** (`2 GB+ RAM`, `16 GB+` storage, pre-SSE4.2 Core 2 Duo / Pentium / Atom), and **Mid-2010 Apple iMacs** (`iMac11,2` / `iMac11,3`).

- **`iLearnOS 3.2` (Concise 4-World Kids Learning & Gaming Console):** Founded and designed by **Deanza McCullouch** (**Dea Vinci Co.** — *"That's another Good iDeaR™"*). Kid-safe, clutter-free **4-World interface** (`Home`, `Learn`, `Games`, `Create`) with **Gather The Crown 3D + Live Game Patcher**, **Zero-Picker Native Console Emulators** (`dolphin-emu` for GameCube/Wii + `retroarch` for GBA/SNES/NES/Genesis), **Xbox USB & Bluetooth Auto-Pair Fix**, **Full Physical Keyboard Controls on Parent Menu**, **5-Minute Zero-Touch Auto-OTA**, **9 languages including Hebrew (`עברית`) RTL**, **Wi-Fi TV Casting**, **YouTube Kids & Kodi**, and **WhatsApp / FaceTime / iMessage / iCloud Hub**.
- **`iMacOS 3.2` (Universal Voice AI, Cast, Comms & MCP Desktop):** Clean lightweight Openbox desktop with `tint2` glass dock, OS-wide Xbox/gamepad control, fixed BlueZ BLE + USB `xpad` controller stack, Wi-Fi TV Casting, **YouTube Kids & Kodi**, offline/online Voice AI, Native `MCP` server host, Native **WhatsApp / FaceTime / iMessage / iCloud**, encrypted **OAuth 2.0** vault, and hardware thermal management.

---

## What's New in `v3.2.0` (Wireless OTA & Universal ISOs)

1. **Xbox USB & Bluetooth Controller Reliability Fix (`imac-usb-gip.py` & `imac-bluez-agent.py`):**
   - **Wired Xbox USB (`imac-usb-gip.py`):** Yields `4.5s` to Debian 13 kernel `xpad` and binds `/sys/bus/usb/drivers/xpad/new_id` before falling back to user-space GIP, adds Series X|S `0x40` chunked GIP ACK decoding, and recognizes Xbox Wireless Adapter PIDs.
   - **Bluetooth LE & Classic (`imac-bluez-agent.py` & `ilearn-cast-bridge.js`):** Keeps BlueZ LE scanning alive during `Pair()`, registers `NoInputNoOutput` agent capability for BLE Xbox controllers, falls back to HOGP UUID `00001812`, enables the **hands-free controller auto-pair & wake watchdog by default**, maps BLE `KEY_BACK`/`KEY_HOMEPAGE` buttons, and exposes `POST /api/bluetooth/autopair-now`.
2. **Full Physical Keyboard Controls on Parent Control Menu + Zero-Touch 5-Minute Auto-OTA:**
   - Press `0–9` (top row or Numpad) to enter PIN `1234`, `Backspace`/`Delete` to edit, `Enter` to unlock, `Arrow Keys` / `Tab` to move focus, `Escape` to close, and single-key shortcuts once unlocked (`[C]` Check OTA, `[U]` Patch OTA, `[B]` Auto-Pair Xbox/BT, `[W]` Wi-Fi, `[T]` Terminal, `[R]` Reboot, `[P]` Power Off) in both `ParentMenuModal` and standalone `/parent-console`.
   - Background `ilearn-update.timer` and `imacos-ota.timer` now poll every **`5min`** (`OnBootSec=10s`), plus iLearn silently calls `POST /api/ota/background-check` 18s after boot so deployed machines auto-download and apply updates without clicking OTA Apply.
3. **Gather The Crown 3D + Consolidated Lore/Design Notes + Live Game Patcher:**
   - Bundled 100% offline inside **Games & Worlds** (`/games/gather-the-crown/`, built from Three.js `0.186.1` with zero CDN dependencies, clean DRI/SwiftShader Chromium WebGL flags, and native Xbox/SSE/keyboard controller bridge) plus an independent **Live Game Patcher** (`gtc-patch` CLI, `/api/games/gtc/*`, and GitHub `games/gather-the-crown/manifest.json`) so future Gather The Crown builds can be pushed in seconds without touching OS images.
4. **Seamless Zero-Picker Native Console Emulators (Dolphin + RetroArch):**
   - Select any game card and play immediately—`launch-emulator-game.sh` automatically routes `.rvz`/`.gcm`/`.iso`/`.wbfs` directly to **`dolphin-emu -b -e`** and `.gba`/`.nes`/`.sfc`/`.n64`/`.md` directly to **`retroarch -f -L`** with auto-configured Xbox/gamepad bindings and `Select + Start` clean exit back to iLearn. Includes 1-click USB ROM import, Samba `[ROMs]` drop share (`\\<host>\ROMs`), and an **Animal Crossing (GameCube)** setup card + Drive/AgorOS handoff note.
5. **Concise 4-World Kid-Friendly UI Redesign:**
   - Replaces 15+ dense Home tiles and the 16-tab bottom dock with **4 clear Bottom Worlds** (`Home`, `Learn`, `Games`, `Create`), **3 Top Header Pills** (`Stars`, `Language`, `☰ Console Menu`), a concise Home featuring **4 World Cards + 1 Gather The Crown 3D spotlight**, and clean zero-scroll sub-hubs (`LearnHub`, `GamesHub`, `CreateHub`, `ConsoleMenuModal`).

---

## Bootable ISOs (Hybrid BIOS MBR + 64-bit/32-bit UEFI + Apple-EFI)

| ISO Image | Use Case |
| :--- | :--- |
| **`iLearnOS-3.2-Universal-x86_64.iso`** | Dedicated Kid-Safe 4-World Console (`16 GB+` disk, `2 GB+` RAM, Micro-PCs, Laptops, Desktops, 2010 iMacs) |
| **`iMacOS-3.2-Universal-x86_64.iso`** | Lightweight Full Desktop with Voice AI, Xbox USB/BT, Wi-Fi Cast, YouTube Kids, Kodi, Emulators & MCP Hub |
| **`CustomOS-Dual-Installer-3.2-Universal-x86_64.iso`** | Dual-OS Installer USB letting you install either `iLearnOS 3.2` or `iMacOS 3.2` |

---

## Automatic Wireless Over-The-Air (OTA) Upgrades

- Machines on `v2.4.0`–`v3.1.0` automatically pull **`v3.2.0`** every **`5 minutes`** / on boot, or apply manually:
  - **Keyboard (`v3.2+`):** `Ctrl + Alt + Shift + P` -> type `1234` + `Enter` -> press `U`
  - **Gamepad:** Hold **`LB + RB + Start`** -> `1234` -> **`Apply Update`**
  - **Terminal (`iLearnOS`):** `sudo ilearn-update apply --yes`
  - **Terminal (`iMacOS`):** `sudo imac-update --apply`
  - **Live Patch Gather The Crown Only:** `sudo gtc-patch apply --yes` (or click **Live Patch** inside Games & Worlds)
