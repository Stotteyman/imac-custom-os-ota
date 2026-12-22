# Custom OS Suite v3.3.0 — `iLearnOS` (Dea Vinci Co. Kids Learning OS) & `iMacOS` (Universal AI, Cast, Comms & MCP Desktop)

Built on official **Debian 13.8.0 ("Trixie") `amd64`** with Universal **Legacy MBR BIOS + 64-bit/32-bit UEFI + Apple-EFI Hybrid Boot** for **present-day Micro-PCs** (Intel N95/N100/N150, Celeron, AMD Ryzen/Athlon), **affordable / donated worldwide computers** (`2 GB+ RAM`, `16 GB+` storage, pre-SSE4.2 Core 2 Duo / Pentium / Atom), and **Mid-2010 Apple iMacs** (`iMac11,2` / `iMac11,3`).

- **`iLearnOS 3.3` (Dea Vinci Co. 20-Game Native Arcade + Gather The Crown `v1.1.0` + Dolphin & RetroArch Console):** Founded and designed by **Deanza McCullouch** (**Dea Vinci Co.** — *"That's another Good iDeaR™"*). Kid-safe, clutter-free **4-World interface** (`Home`, `Learn`, `Games`, `Create`) with **20 Original Learning & Fun Games**, **Gather The Crown 3D `v1.1.0` Full Controller & Touch Port + Live Patcher**, **Verified Zero-Picker Native Console Emulators** (`dolphin-emu` for GameCube/Wii + `retroarch` for GBA/SNES/NES/Genesis + Browser `.zip`/`.iso`/`.rvz` Upload), **Xbox USB & Bluetooth Auto-Pair**, **Full Physical Keyboard Controls on Parent Menu**, **5-Minute Zero-Touch Auto-OTA**, **9 languages including Hebrew (`עברית`) RTL**, **Wi-Fi TV Casting**, **YouTube Kids & Kodi**, and **WhatsApp / FaceTime / iMessage / iCloud Hub**.
- **`iMacOS 3.3` (Universal Voice AI, Cast, Comms & MCP Desktop):** Clean lightweight Openbox desktop with `tint2` glass dock, OS-wide Xbox/gamepad control, fixed BlueZ BLE + USB `xpad` controller stack, Wi-Fi TV Casting, **YouTube Kids & Kodi**, offline/online Voice AI, Native `MCP` server host, Native **WhatsApp / FaceTime / iMessage / iCloud**, encrypted **OAuth 2.0** vault, and hardware thermal management.

---

## What's New in `v3.3.0` (Wireless OTA & Universal ISOs)

1. **20 Original Native Games (`src/arcade/` — 10 Learning + 10 Fun) in Paginated `GamesHub`:**
   - **10 Original Learning Games:** Number Ninjas, Word Rocket Phonics, Geo Explorer Safari, Sunny Clock Tower, Little Market Cashier, Color & Potion Lab, Robo-Path Coder, Pattern Express Train, Solar System Hopper, and Mystery Clue Detective.
   - **10 Original Fun Games:** Dino Island Dash, Starlight Kart Racers, Coral Reef Diver, Cozy Pizza Chef, Balloon Pop Carnival, Animal Drum Parade, Cozy Block Builder, Cosmic Paddle Bounce (1P/2P), Lilypad River Hop, and Pocket Pet Sanctuary.
   - **Clutter-Free Kids Navigation:** Clean 4-tab switcher (`⭐ Featured`, `🧠 Learning (10)`, `🕹️ Fun Arcade (10)`, `🎲 Classics & Consoles`) showing **`<= 6` tiles per view**, plus **🎲 Surprise Me!**, Xbox/gamepad + keyboard + touch/mouse input, synthesized SFX, 9-language localized titles, and strict `0 px` scroll overflow.
2. **Gather The Crown `v1.1.0` Full Control Port (`gtc-v1.1.0`):**
   - Filters `applesmc` accelerometer spam out of `navigator.getGamepads()` so `GameEngine.ts` never double-fires Jump + Attack or drifts endlessly on Mac hardware.
   - Maps full Xbox W3C + raw Linux `xpad` controls (`Left Stick` move, `Right Stick` orbital camera, `A` Jump, `B` Dash tap / Crouch hold, `X`/`RT` Light Attack, `Y` Collect Spoils vs Interact, `LB`/`RB` Special/Throw, `LT` Aim Lock hold, `D-Pad`/`Start`/`Select` + `Select+Start` return).
   - Relays keyboard keys cleanly across the iframe (`gtc-key-forward`) and injects an offline `window.pillowfort.gamepad` polyfill + Touch HUD.
3. **Verified Dolphin & Animal Crossing Installation Pipeline:**
   - Reliable systemd background installer (`systemd-run --unit=ilearn-emulators-install`, `flock` lock guard, `qt6-qpa-plugins`, `libsdl2-2.0-0`), deep 4-level USB/ROMs scanner with GameCube/Wii disc magic-byte detection (`0xC2339F3D`, `GALE01`/`GAFE01`) & `.zip` auto-extraction, `.3ds`/`.cia` wrong-platform warning, direct browser file upload (`POST /api/games/upload-rom`), and `launch-emulator-game.sh` with `QT_QPA_PLATFORM=xcb`, `SIDevice0 = 6`, `Escape` hotkey exit, and automatic window restore.

---

## Bootable ISOs (Hybrid BIOS MBR + 64-bit/32-bit UEFI + Apple-EFI)

| ISO Image | Use Case |
| :--- | :--- |
| **`iLearnOS-3.3-Universal-x86_64.iso`** | Dedicated Kid-Safe 4-World Console (`16 GB+` disk, `2 GB+` RAM, Micro-PCs, Laptops, Desktops, 2010 iMacs) |
| **`iMacOS-3.3-Universal-x86_64.iso`** | Lightweight Full Desktop with Voice AI, Xbox USB/BT, Wi-Fi Cast, YouTube Kids, Kodi, Emulators & MCP Hub |
| **`CustomOS-Dual-Installer-3.3-Universal-x86_64.iso`** | Dual-OS Installer USB letting you install either `iLearnOS 3.3` or `iMacOS 3.3` |

---

## Automatic Wireless Over-The-Air (OTA) Upgrades

- Machines on `v2.4.0`–`v3.2.0` automatically pull **`v3.3.0`** every **`5 minutes`** / on boot, or apply manually:
  - **Keyboard (`v3.2+`):** `Ctrl + Alt + Shift + P` -> type `1234` + `Enter` -> press `U`
  - **Gamepad:** Hold **`LB + RB + Start`** -> `1234` -> **`Apply Update`**
  - **Terminal (`iLearnOS`):** `sudo ilearn-update apply --yes`
  - **Terminal (`iMacOS`):** `sudo imac-update --apply`
  - **Live Patch Gather The Crown Only:** `sudo gtc-patch apply --yes` (or click **Live Patch** inside Games & Worlds)
