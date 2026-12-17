#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# AgorOS Universal First-Boot OTA Activator & v2.0 Voice AI / MCP / OAuth Installer
# Works on BOTH iMacOS (General-Use) and iLearnOS (Kids Console) installed from v1.x USB!
# Run on the Mid-2010 iMac:
#   curl -fsSL https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/activate.sh | sudo bash
# ==============================================================================

if [[ "${EUID}" -ne 0 ]]; then
  echo "[ERROR] Please run with sudo: curl -fsSL https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/activate.sh | sudo bash"
  exit 1
fi

echo "=== Connecting Mid-2010 iMac to Live AgorOS v2.0 OTA Update Feed ==="

if [[ -f /etc/ilearn-parent-pin || -d /opt/ilearn-app ]]; then
  echo "[Detected OS]: iLearnOS (2010 iMac Kids Console)"
  cat > /etc/ilearn-ota.conf <<'EOF'
MANIFEST_URL="https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/ilearnos/manifest.json"
RCLONE_REMOTE=""
OTA_MODE="auto"
KEEP_BACKUPS=3
AUTO_APPLY_APP=true
AUTO_APPLY_CONFIGS=true
AUTO_APPLY_APT=false
EOF

  echo "Upgrading /usr/local/bin/ilearn-update to v2.0 (Voice AI + MCP + OAuth capable)..."
  curl -fsSL "https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/ilearnos/ilearn-update" -o /usr/local/bin/ilearn-update
  chmod 0755 /usr/local/bin/ilearn-update

  echo "Downloading & applying iLearnOS v2.0.0 OTA Update (Voice Buddy + Parent MCP/OAuth Hub)..."
  /usr/local/bin/ilearn-update apply --yes
  echo "=== iLearnOS v2.0.0 Voice Buddy & Parent AI/MCP/OAuth Hub Installed! ==="
  echo "  - Kids Voice Buddy: Tap 'Voice Buddy' on screen or press Win+5"
  echo "  - Parent AI, MCP & Google OAuth Setup: Press Ctrl+Alt+Shift+P (or Win+Alt+P) -> AI-Hub"

else
  echo "[Detected OS]: iMacOS (General-Use 2010 iMac Desktop)"
  mkdir -p /etc/imacos /var/lib/imacos/staging /var/lib/imacos/rollback
  cat > /etc/imacos/config.env <<'EOF'
IMACOS_MANIFEST_URL="https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/imacos/manifest.json"
IMACOS_CHANNEL="stable"
IMACOS_HARDWARE_ID="imac-mid-2010"
IMACOS_CURRENT_VERSION="1.0.0"
IMACOS_STATE_DIR="/var/lib/imacos"
IMACOS_LOG_FILE="/var/log/imac-update.log"
IMACOS_AUTO_APPLY="1"
EOF

  # Ensure imac-update allows large AI model archive timeout (900s)
  if [[ -f /usr/local/bin/imac-update ]]; then
    sed -i 's/--max-time 180/--max-time 900/g' /usr/local/bin/imac-update || true
  fi

  echo "Downloading & applying iMacOS v2.0.0 OTA Update (Voice AI + Native MCP Host + OAuth Hub)..."
  /usr/local/bin/imac-update --apply
  echo "=== iMacOS v2.0.0 Voice AI, Native MCP & OAuth Hub Installed! ==="
  echo "  - Press Win+Space (or click 'Voice AI Assistant' on Desktop) to speak with your OS AI"
  echo "  - Press Win+M (or click 'AI, MCP & OAuth Hub' on Desktop) to configure Google/GitHub/AI OAuth & MCP servers"
fi
