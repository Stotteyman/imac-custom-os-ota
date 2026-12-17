# Mid-2010 Intel iMac (`iMac11,2` / `iMac11,3`) — Custom OS Builds + v2.0 Voice AI, MCP & OAuth OTA

Built on verified official **Debian 13.8.0 ("Trixie") `amd64`**, authored with **Apple Partition Map (`Apple_HFS` APM) + GPT + Hybrid MBR + UEFI (`BOOTX64.EFI`) + BIOS El Torito** boot tables, and paired with the live **v2.0.0 Over-The-Air (OTA) Internet Update** adding **2010-iMac SSE4.2 Offline/Online Voice AI, Native Model Context Protocol (MCP) Host, and Encrypted Google/GitHub/AI OAuth Connections**.

---

## 1. Booting From Your Existing 16 GB SanDisk USB Drive (No Re-Flash Needed)

1. **Plug into rear USB/RJ-45 ports of the Mid-2010 iMac:**
   - The **16 GB SanDisk Cruzer Glide Dual-OS USB drive**
   - Wired **Windows USB keyboard** + USB mouse
   - **Ethernet cable** (or connect Wi-Fi after first boot)
2. **Hold `Left Alt` at the startup chime** -> choose **`EFI Boot`** -> press **`Enter`**.
3. **Select which OS to install:**
   - **`1`** -> **iLearnOS (2010 iMac Kids Console)**
   - **`2`** -> **iMacOS (2010 iMac General-Use Desktop)**

---

## 2. Applying the First Internet Update (`v2.0.0` Voice AI + Native MCP + OAuth Hub)

Once your newly installed iMac boots up and is connected to Ethernet or Wi-Fi, run this single command in a terminal (`Win + T` in **iMacOS**, or `Ctrl + Alt + Shift + P` -> PIN `1234` -> `Terminal` in **iLearnOS**):

```bash
curl -fsSL https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/activate.sh | sudo bash
```

*(Official GitHub Release Feed: `https://github.com/Stotteyman/imac-custom-os-ota/releases/tag/v2.0.0`)*

What `activate.sh` does automatically:
- Auto-detects whether the iMac is running **iLearnOS** or **iMacOS**.
- Enrolls the iMac permanently in the live SHA-256-verified **AgorOS OTA Feed** (`https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/imacos/manifest.json` or `https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/ilearnos/manifest.json`) with daily background checks and 1-command rollback snapshots.
- Downloads, verifies 64-character SHA-256 checksums, and installs **v2.0.0**:
  - **Offline Neural Voice TTS (`Piper` + `en_US-amy-medium.onnx`):** Natural human voice running natively on the 2010 Intel Nehalem CPU (`SSE4.2`, zero AVX instructions), plus online `Edge-TTS` studio voices and `espeak-ng` fallback.
  - **Offline Microphone Speech-to-Text (`whisper.cpp` SSE4.2 + `ggml-tiny.en-q5_1.bin`):** Pure WebAudio 16 kHz WAV capture transcribed locally on CPU with zero cloud API required.
  - **Offline Local Brain (`llama.cpp` SSE4.2 + `Qwen2.5-0.5B-Instruct Q4_K_M`) + Multi-AI Cloud Routing:** Answers immediately offline on first boot, and automatically upgrades to **AgorOS Sovereign Brain**, **Google Gemini**, **Anthropic Claude**, or **OpenAI / ChatGPT** when connected.
  - **Native OAuth 2.0 Control Center (AES-256-GCM Encrypted Vault):**
    - **Google OAuth 2.0 (PKCE Loopback `127.0.0.1:7770/oauth/google/callback`):** Import `client_secret.json` or paste Client ID to link Google Drive, Gmail, Docs, Sheets, Calendar & Gemini OAuth.
    - **GitHub & Copilot OAuth (RFC 8628 Device Flow):** 1-click browser device code sign-in.
    - **One-Click CLI OAuth Sign-In Launchers:** Interactive desktop OAuth login buttons for `gemini`, `claude`, `codex`, and `gh copilot`.
  - **Native MCP Server Host & CLI Sync:**
    - Built-in **`imac-system` MCP** (CPU/RAM/disk health, `applesmc` temperatures & 3-fan RPMs, PipeWire volume control, AI notes, desktop app launcher) and **`google-workspace` MCP** (auto-enabled on Google OAuth sign-in for Drive, Gmail & Calendar!).
    - Add any custom `stdio` (`npx @modelcontextprotocol/...`) or remote `HTTP` MCP server, inspect `tools/list` live, and click **"Sync MCPs to Claude / Gemini / Codex"** to write `~/.claude.json`, `~/.gemini/settings.json`, and `~/.codex/config.toml` simultaneously.

---

## 3. Using Voice AI, MCP & OAuth in Each OS

### In `iMacOS v2.0` (General-Use Desktop — Login: `imac` / `imacos-setup-change-me`)
- **`Win + Space`** (or Desktop icon **"Voice AI Assistant"**): Open the Voice & Chat Assistant (`http://127.0.0.1:7770/?tab=voice`).
- **`Win + M`** (or Desktop icon **"AI, MCP & OAuth Hub"**): Open the OAuth Accounts & Native MCP Server Manager (`http://127.0.0.1:7770`).
- **Terminal CLI:** Run `imacos-ai "check my iMac CPU temps"`, `imacos-ai --hub`, or `imacos-ai --sync-mcp`.

### In `iLearnOS v2.0` (Kids Console — Auto-Login `kids`, Parent PIN `1234`)
- **Kids Voice Tutor ("iLearn Voice Buddy"):** Tap the floating **"🎤 Voice Buddy"** button in the bottom-right corner of iLearn, or press **`Win + 5`**. Locked strictly to kid-safe tutoring (phonics, reading, math, science, stories); all OAuth, MCP, and admin tabs are hidden and PIN-locked.
- **Parent AI, MCP & Google OAuth Setup:** Press **`Ctrl + Alt + Shift + P`** (or **`Win + Alt + P`**) -> enter Parent PIN (`1234`) -> select **`AI-Hub`**.
