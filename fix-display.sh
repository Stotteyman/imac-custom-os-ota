#!/usr/bin/env bash
# ==============================================================================
# Stotteyman Custom OS Suite v2.2 — Mid-2010 iMac 4-Quadrant Display Fix (OTA)
# Usage: curl -fsSL https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/fix-display.sh | sudo bash
# ==============================================================================
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run with sudo: curl -fsSL https://raw.githubusercontent.com/Stotteyman/imac-custom-os-ota/main/fix-display.sh | sudo bash" >&2
  exit 1
fi

echo "[1/4] Removing legacy xserver-xorg-video-radeon/ati DDX packages..."
apt-get purge -y xserver-xorg-video-radeon xserver-xorg-video-ati xserver-xorg-video-amdgpu xserver-xorg-video-all 2>/dev/null || true

echo "[2/4] Disabling radeon KMS 4-quadrant split in modprobe + initramfs..."
mkdir -p /etc/modprobe.d /etc/X11/xorg.conf.d /usr/local/sbin
cat > /etc/modprobe.d/imac2010-efi-display.conf << 'EOF'
options radeon modeset=0
blacklist radeon
EOF

echo "[3/4] Installing Apple-EFI GOP simpledrm Xorg display guard..."
cat > /usr/local/sbin/imac-display-guard << 'DG_EOF'
#!/usr/bin/env bash
set -euo pipefail
mkdir -p /etc/X11/xorg.conf.d
CONF="/etc/X11/xorg.conf.d/10-imac-display.conf"
if [[ -e /dev/dri/card0 ]]; then
  DRV_LINK="$(readlink -f /sys/class/drm/card0/device/driver 2>/dev/null || true)"
  DRV_NAME="$(basename "${DRV_LINK}" 2>/dev/null || true)"
  if [[ "${DRV_NAME}" == "simple-framebuffer" || "${DRV_NAME}" == "simpledrm" ]] || grep -qw "nomodeset" /proc/cmdline 2>/dev/null; then
    cat > "${CONF}" << 'EOF'
Section "Device"
    Identifier  "Apple EFI GOP Native Framebuffer (simpledrm)"
    Driver      "modesetting"
    Option      "kmsdev" "/dev/dri/card0"
    Option      "AccelMethod" "none"
    Option      "SWcursor" "true"
EndSection
EOF
  else
    rm -f "${CONF}"
  fi
elif [[ -e /dev/fb0 ]]; then
  cat > "${CONF}" << 'EOF'
Section "Device"
    Identifier  "Fallback Linear Framebuffer (fbdev)"
    Driver      "fbdev"
    Option      "fbdev" "/dev/fb0"
EndSection
EOF
else
  rm -f "${CONF}"
fi
DG_EOF
chmod 0755 /usr/local/sbin/imac-display-guard
/usr/local/sbin/imac-display-guard || true

cat > /etc/systemd/system/imac-display-guard.service << 'SVC_EOF'
[Unit]
Description=Configure Xorg for Apple EFI GOP simpledrm Framebuffer
DefaultDependencies=no
After=local-fs.target systemd-udevd.service
Before=display-manager.service lightdm.service

[Service]
Type=oneshot
ExecStart=/usr/local/sbin/imac-display-guard

[Install]
WantedBy=multi-user.target
SVC_EOF
systemctl daemon-reload
systemctl enable imac-display-guard.service 2>/dev/null || true

echo "[4/4] Updating /etc/default/grub for native 2560x1440 / 1920x1080 32-bit Apple EFI GOP..."
if [[ -f /etc/default/grub ]]; then
  sed -i 's|^GRUB_CMDLINE_LINUX_DEFAULT=.*|GRUB_CMDLINE_LINUX_DEFAULT="quiet nomodeset radeon.modeset=0 acpi_backlight=native"|' /etc/default/grub || true
  sed -i '/^GRUB_GFXMODE=/d; /^GRUB_GFXPAYLOAD_LINUX=/d' /etc/default/grub || true
  cat >> /etc/default/grub << 'GRUB_EOF'
GRUB_GFXMODE=2560x1440x32,1920x1080x32,1680x1050x32,1280x800x32,auto
GRUB_GFXPAYLOAD_LINUX=keep
GRUB_EOF
  update-initramfs -u || true
  update-grub || true
fi

echo "Done! Reboot now (sudo reboot) for crisp native full-screen Apple EFI graphics."
