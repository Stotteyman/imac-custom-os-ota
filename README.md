# Custom OS Suite v3.6.0 — `iLearnOS` (Dea Vinci Co. Kids Learning OS) & `iMacOS` (Universal AI, Cast, Comms & MCP Desktop)

Built on official **Debian 13.8.0 ("Trixie") `amd64`** with Universal **Legacy MBR BIOS + 64-bit/32-bit UEFI + Apple-EFI Hybrid Boot** for **present-day Micro-PCs** (Intel N95/N100/N150, Celeron, AMD Ryzen/Athlon), **affordable / donated worldwide computers** (`2 GB+ RAM`, `16 GB+` storage, pre-SSE4.2 Core 2 Duo / Pentium / Atom), and **Mid-2010 Apple iMacs** (`iMac11,2` / `iMac11,3`).

- **`iLearnOS 3.6.0` (Dea Vinci Co. Parent-Only Emulators & Connected ROM Directory + Deep System/Game Lag Fix + `gtc-v1.3.0`):** Founded and designed by **Deanza McCullouch** (**Dea Vinci Co.** — *"That's another Good iDeaR™"*). Moves all emulator installation (`Dolphin`, `RetroArch`, Libretro cores), ROM downloads/uploads/USB imports, and `Gather The Crown` live-patching strictly behind Parent Controls (`[E]` + HTTP `403` Parent PIN enforcement), adds a Connected ROM Directory (`roms-catalog-v1` + Internet Archive API search + Parent Browser `/home/kids/Games/ROMs/_inbox` auto-importer), and eliminates root-cause GPU/DRI, frame-pacing, emulator, Canvas2D, and 3D performance bottlenecks.
- **`iMacOS 3.6.0` (Universal Voice AI, Cast, Comms & MCP Desktop):** Clean lightweight Openbox desktop with DRI `render` group GPU access, `PERF_MODE=auto` smart pacing, multi-threaded Dolphin `OGL` + speedhacks & tuned `RetroArch`, zero-fork `libX11` gamepad mouse, native `customos-diag` diagnostics, `Super+K` / `Win+K` wireless display switcher, YouTube Kids & Kodi, offline/online Voice AI, Native `MCP` server host, Native WhatsApp/FaceTime/iMessage/iCloud, and encrypted OAuth 2.0 vault.

---

## What's New in `v3.6.0`, `gtc-v1.3.0` & `roms-catalog-v1`

1. **Strict Parent-Only Emulator & Game Installation + Connected ROM Directory (`[E]`):**
   - **Zero Setup Clutter in Kids Mode:** Removed emulator install buttons, ROM upload/USB import forms, unplayable disc-setup cards, and GTC live-patch controls from Kids `GamesHub` and `GatherTheCrownPlayer`. Kids mode only shows ready-to-play titles whose emulator engine is installed.
   - **Parent PIN `403` API Enforcement:** All mutating `/api/games/*` endpoints (`install-emulators`, `download-rom`, `upload-rom`, `import-usb`, `delete-rom`, `open-rom-site`, `inbox-scan`, `gtc/patch`, `gtc/rollback`) reject unauthorized calls with HTTP `403`.
   - **Connected ROM Directory + Parent Browser Inbox:** Parent Controls **`[E]`** installs `Dolphin` or `RetroArch` (Debian 13 cores: `libretro-nestopia`, `libretro-mgba`, `libretro-gambatte`, `libretro-snes9x`, `libretro-genesisplusgx`, `libretro-desmume`), searches both the curated **`roms-catalog-v1`** release and **Internet Archive**, downloads & SHA-256 verifies `.zip`/disc/cart ROMs with 1 click into `/home/kids/Games/ROMs`, and auto-imports any archive downloaded in Parent Browser via `/home/kids/Games/ROMs/_inbox`.
2. **Deep System-Wide & Game Lag Elimination:**
   - **GPU / DRI Render Permissions & Smart Frame Pacing (`PERF_MODE=auto`):** Adds `render` group + `/dev/dri/renderD*` `0666` udev access so Chromium/Mesa uses hardware GL instead of llvmpipe, unlocks high-Hz frame limits when HW DRI is active (or VSyncs cleanly on CPU `simpledrm`), and allows the occluded kiosk to sleep at ~0% CPU during external emulator sessions.
   - **Eliminated 10 kHz Parent `rAF` Spin + Canvas2D & Emulator Speedups:** Stopped parent `KidsLearnPlay.jsx` gamepad polling & `diagnosticsProfiler` from spinning `requestAnimationFrame` behind active games (`40,450 -> 0` calls during GTC), optimized Canvas2D Arcade games (`alpha: false`, cached gradients, `<= 960x540` canvas cap -> **`234.7 FPS` DinoDash** at `2560x1440`), replaced Dolphin's slow `"Software Renderer"` with multi-threaded `OGL` + `GFX.ini` speedhacks & non-`exec` shell restore trap, and auto-configured `RetroArch` (`gl` on DRI / `sdl2` on `simpledrm`, `video_threaded = "true"`).
   - **`Gather The Crown v1.3.0` (`gtc-v1.3.0`):** Fixes extreme resolution collapse (`0.24` crisp `352x198` floor, removing `fps < 56` ratchet trap), skips sky/mountain shader overdraw in software GL, converts static world geometry to `MeshBasicMaterial` + frustum dot culling, and hits **`118.5 FPS`** (`8.44 ms/frame`, `54` draws) on `2560x1440` Chromium SwiftShader.

---

## Bootable ISOs (Hybrid BIOS MBR + 64-bit/32-bit UEFI + Apple-EFI)

| ISO Image | Use Case |
| :--- | :--- |
| **`iLearnOS-3.3-Universal-x86_64.iso`** | Dedicated Kid-Safe 4-World Console (`16 GB+` disk, `2 GB+` RAM, Micro-PCs, Laptops, Desktops, 2010 iMacs) |
| **`iMacOS-3.3-Universal-x86_64.iso`** | Lightweight Full Desktop with Voice AI, Xbox USB/BT, Wi-Fi Cast, YouTube Kids, Kodi, Emulators & MCP Hub |
| **`CustomOS-Dual-Installer-3.3-Universal-x86_64.iso`** | Dual-OS Installer USB letting you install either `iLearnOS 3.3` or `iMacOS 3.3` |

---

## Automatic Wireless Over-The-Air (OTA) Upgrades

- Machines automatically pull **`v3.6.0`** on boot / timer, or apply from Parent Controls:
  - **Keyboard:** `Ctrl + Alt + Shift + P` -> type `1234` + `Enter` -> press `U` (or `E` for Emulators & Connected ROM Directory)
  - **Gamepad:** Hold **`LB + RB + Start`** -> `1234` -> **`Apply Update`**
  - **Terminal (`iLearnOS`):** `sudo ilearn-update apply --yes`
  - **Terminal (`iMacOS`):** `sudo imac-update --apply`
  - **Live Patch Gather The Crown Only:** Parent Controls **`[E] -> Check GTC Patch`** or `sudo gtc-patch apply --yes`
