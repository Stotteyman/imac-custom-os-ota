# Custom OS Suite v3.5.1 — `iLearnOS` (Dea Vinci Co. Kids Learning OS) & `iMacOS` (Universal AI, Cast, Comms & MCP Desktop)

Built on official **Debian 13.8.0 ("Trixie") `amd64`** with Universal **Legacy MBR BIOS + 64-bit/32-bit UEFI + Apple-EFI Hybrid Boot** for **present-day Micro-PCs** (Intel N95/N100/N150, Celeron, AMD Ryzen/Athlon), **affordable / donated worldwide computers** (`2 GB+ RAM`, `16 GB+` storage, pre-SSE4.2 Core 2 Duo / Pentium / Atom), and **Mid-2010 Apple iMacs** (`iMac11,2` / `iMac11,3`).

- **`iLearnOS 3.5.1` (Dea Vinci Co. Anti-Skip Smoothness Engine + Native Hardware/Client Diagnostics + `gtc-v1.2.1`):** Founded and designed by **Deanza McCullouch** (**Dea Vinci Co.** — *"That's another Good iDeaR™"*). Fixes CPU `powersave` locking, eliminates `xprop`/`dmesg`/`pactl`/`xrandr` background subprocess storms, upgrades the analog cursor to GPU `translate3d` (`0` React root re-renders), filters stick ADC noise on SSE with `TCP_NODELAY`, and bakes in live system/experience diagnostics (Parent Menu `[D]`, Live Perf HUD `[H]`, USB/JSON export, and `customos-diag` CLI) alongside **`Win+K` Miracast**, **Active-LE Xbox Bluetooth**, **Auto-Power USB controllers**, **`100+ FPS` Arcade & `Gather The Crown v1.2.1`**, and **QR PiP Calls**.
- **`iMacOS 3.5.1` (Universal Voice AI, Cast, Comms & MCP Desktop):** Clean lightweight Openbox desktop with the full `v3.5.1` anti-skip daemon stack, zero-fork `libX11` gamepad mouse, unlocked thermal CPU governor up to `83°C`, `ShadowFB` display tuning, native `customos-diag` diagnostics, `Super+K` / `Win+K` wireless display switcher, YouTube Kids & Kodi, offline/online Voice AI, Native `MCP` server host, Native WhatsApp/FaceTime/iMessage/iCloud, and encrypted OAuth 2.0 vault.

---

## What's New in `v3.5.1` & `gtc-v1.2.1` (Wireless OTA Update)

1. **System-Wide Anti-Skip & Input-Latency Overhaul:**
   - Raises `imac-thermal-guard` CPU `powersave` ceiling from `58°C` -> `83°C` (`schedutil`/`ondemand` during normal operation), replaces `8/sec` `xprop` forks with in-process `libX11.so.6` `ctypes` lookups + adaptive `select()` sleeping, eliminates `2s` `dmesg` and `3.5s` `pactl`/`xrandr`/PiP subprocess storms, adds `TCP_NODELAY` + quantized stick-noise filtering on `:5055`/`:5000`, converts `#ilearn-gp-cursor` to zero-re-render `translate3d()`, fixes every-3.5s `AudioContext.setSinkId()` glitches, enables `ETag`/`304` caching for static bundles, and smooths frame pacing in `Gather The Crown v1.2.1`.
2. **Built-In Hardware & Experience Diagnostics Gathering:**
   - Adds `/api/diagnostics/*` + `/usr/local/bin/customos-diag` collecting CPU clocks/governor/temp/fans, memory/`zram`, `ShadowFB`/DRM driver, `:5055` event-loop `p99`, gamepad SSE noise suppression, per-experience **FPS / `1% Low FPS` / input-to-paint `p95` latency**, and automatic **Bottleneck Detection**, with 1-click USB/JSON export in Parent Menu **`[D]`** and optional **`[H]` Live FPS HUD**.
3. **Full `v3.5.0` Hardware Feature Stack Included:**
   - Automatic USB controller 5V VBUS power-on + GIP `0x05`/`0x0A` Solid Guide LED, Active BLE-first BlueZ Xbox discovery, Windows `Win+K` equivalent Miracast WFD casting, persistent QR setup for FaceTime & YouTube Kids, pinned always-on-top calls/videos, and zero `DOCTYPE` API error handling.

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
