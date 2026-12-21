# Custom OS Suite v2.6.0 — `iLearnOS` (Dea Vinci Co. Kids Learning OS) & `iMacOS` (Universal AI, MCP & OAuth Desktop)

Built on official **Debian 13.8.0 ("Trixie") `amd64`** with Universal **Legacy MBR BIOS + 64-bit/32-bit UEFI + Apple-EFI Hybrid Boot** for **present-day Micro-PCs** (Intel N95/N100/N150, Celeron, AMD Ryzen/Athlon), **affordable / donated worldwide computers** (`2 GB+ RAM`, `16 GB+` storage, pre-SSE4.2 Core 2 Duo / Pentium / Atom), and **Mid-2010 Apple iMacs** (`iMac11,2` / `iMac11,3`).

- **`iLearnOS 2.6` (Kids Interactive Learning Console):** Founded and designed by **Deanza McCullouch** (**Dea Vinci Co.** — *"That's another Good iDeaR™"*). Dedicated, kid-safe learning OS with **9 full languages including Hebrew (`עברית`) RTL**, **In-App `🌍 Speak Languages` Speaking Academy**, **Native WhatsApp Voice & Video Calling with Easy Login**, **Zero-Blank Branded Boot**, and native **USB / Bluetooth Controller + Headset + Wi-Fi TV Cast** plug-and-play.
- **`iMacOS 2.6` (Universal Voice AI, MCP & OAuth Desktop):** Clean lightweight Openbox desktop with OS-wide gamepad mouse control, offline/online Voice AI, Native `MCP` server host, Native **WhatsApp Calling** shortcut (`Super+W`), encrypted **OAuth 2.0** vault, and hardware thermal management.

---

## What's New in `v2.6.0` (Wireless OTA & Universal ISOs)

1. **Zero-Blank / Zero-Black / Zero-Console-Text Branded Boot:**
   - Branded graphics cover the entire boot sequence: `GRUB_TIMEOUT=0` + stripped `Loading Linux...` messages -> kernel/initramfs (`console=tty3`, `loglevel=0`, `vt.global_cursor_default=0`) -> custom `ilearnos` / `imacos` **Plymouth** script splash + zero-dependency **`customos-fb-splash` (`/dev/fb0`)** -> masked `getty@tty1` -> **LightDM `Xsetup`** (`customos-xsetup-branding`) -> **Openbox fullscreen startup curtain** (`customos-x11-curtain`) -> inline pre-React gradient splash inside `index.html`.
2. **Native OS WhatsApp Voice & Video Calling + Easy Sign-In:**
   - Persistent `~/.config/chromium-whatsapp` multi-device session profile + Managed Chromium Enterprise Policy (`/etc/chromium/policies/managed/ilearnos-whatsapp-media.json`) pre-granting webcam (`iSight` / USB camera), microphone, and notifications.
   - Built-in **Companion Extension** (`whatsapp-companion-ext`) injecting **1-Click `1.4x` QR Code Zoom**, **1-Click 8-Digit Phone-Code Pairing**, **Voice & Video Ready** status pill, and floating **`⭐ Back to iLearn`** return button.
   - Integrated `WhatsAppCallModal` inside `iLearn` with live webcam check, headset status, and large touchscreen/controller on-screen phone dialpad (`+` `0–9`), plus `Super+W` / application launcher on `iMacOS`.
3. **Complete 9-Language OS & App + Main Language at Install + Speaking Academy:**
   - **9 Languages:** English (`en`), Spanish (`es`), French (`fr`), Portuguese (`pt`), German (`de`), Chinese (`zh`), Arabic (`ar` RTL), Hindi (`hi`), and **Hebrew (`he` `עברית` RTL + 22-letter Aleph-Bet `א..ת`)**.
   - **Main Language Selected During Installation:** Unlocked installer prompts for **Language, Country, and Keyboard** at startup; `/etc/default/locale` maps automatically into `/etc/imac-ai-hub/language.env` (`OS_MAIN_LANG` & `OS_LANG`).
   - **In-App `🌍 Speak Languages` Academy:** Teaches speaking any of the other 8 languages using the child's Main Language across **6 topics (48 vocabulary phrases with native script + phonetic pronunciation guides)** and **4 interactive modes**: *Listen & Learn*, *Speak & Practice* (live mic level meter + voice playback), *Listen & Find Quiz*, and *Conversation Buddy*.
   - **Multilingual Voice AI:** Language-accurate `Piper Neural` & bundled multilingual `espeak-ng` speech synthesis across all 9 languages (including native `he` Hebrew + phonetic fallback), background voice pre-fetching, and localized **Voice Buddy** prompts.
4. **Universal Micro-PC & Low-Cost Worldwide PC Hardware Support:**
   - **`universal-hw-tune.sh` & `imac-hw-tune.service`:** Automatically configures **`/dev/zram0`** compressed `zstd` RAM swap (`50%` RAM, priority `100`, `vm.swappiness=100`), applies DMI-conditional KMS (`nomodeset radeon.modeset=0` and `blacklist radeon` **only** on Apple `iMac10/11/12`; native KMS on Intel N95/N100, AMD Ryzen/Athlon, and standard laptops), tunes Chromium flags dynamically for `<= 3.2 GB RAM` machines, and guards `llama-server` / `whisper-cli` behind an `SSE4.2` CPU check (zero `SIGILL` crashes on older Core 2 Duo / Pentium / Atom chips).

---

## Bootable ISOs (Hybrid BIOS MBR + 64-bit/32-bit UEFI + Apple-EFI)

| ISO Image | Use Case |
| :--- | :--- |
| **`iLearnOS-2.6-Universal-x86_64.iso`** | Dedicated Kid-Safe Learning OS (`16 GB+` SSD/eMMC/NVMe/HDD, `2 GB+` RAM, Micro-PCs, Laptops, Desktops, 2010 iMacs) |
| **`iMacOS-2.6-Universal-x86_64.iso`** | Lightweight Full Desktop with Voice AI, Native MCP Host, OAuth Hub & WhatsApp Calling |
| **`Stotteyman-DualOS-iLearnOS-and-iMacOS-2.6-Universal-x86_64.iso`** | Dual-OS Installer USB letting you install either `iLearnOS 2.6` or `iMacOS 2.6` |

- Default boot options use **Universal Native KMS** (`Main Language Picker` -> `Wi-Fi Picker` -> `Auto Disk`).
- Dedicated **2010 Apple iMac / Safe Graphics Mode** entries remain right on the boot menu for Apple EFI GOP `simpledrm` displays.

---

## Automatic Wireless Over-The-Air (OTA) Upgrades

- Any machine on `v2.4.0`–`v2.5.1` updates automatically to **`v2.6.0`** on boot or Wi-Fi connection (using strict semver upgrade comparison so newer versions never downgrade), or run manually:
  - Kiosk Shortcut: **`Ctrl + Alt + Shift + P`** -> Parent PIN **`1234`** -> **`OTA-Apply`**
  - Terminal (`iLearnOS`): `sudo ilearn-update apply --yes`
  - Terminal (`iMacOS`): `sudo imac-update --apply`
