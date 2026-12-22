#!/usr/bin/env bash
# Installs vr, adb and the USB permission rule for Quest headsets.
set -e

main() {
  local url=https://raw.githubusercontent.com/isz3n0befr/quest-vr/main/vr
  local user tmp
  user=$(id -un)
  echo "Installing adb and tools..."
  sudo apt-get update
  sudo apt-get install -y adb curl android-sdk-platform-tools-common

  echo "Downloading vr..."
  tmp=$(mktemp)
  curl -fsSL "$url" -o "$tmp"
  sudo install -m 755 "$tmp" /usr/local/bin/vr
  rm -f "$tmp"

  echo "Setting up USB permission..."
  sudo usermod -aG plugdev "$user"
  echo 'SUBSYSTEM=="usb", ATTR{idVendor}=="2833", MODE="0660", GROUP="plugdev"' |
    sudo tee /etc/udev/rules.d/51-quest.rules >/dev/null
  sudo udevadm control --reload-rules || true
  sudo udevadm trigger || true
  adb kill-server >/dev/null 2>&1 || true

  cat <<'DONE'

Done! Next:
  1. Shut down Linux (right-click Terminal > Shut down Linux) and reopen it.
     Not on a Chromebook? Log out and back in.
  2. Plug in your Quest. On a Chromebook, also turn on its USB switch in Linux settings.
  3. Put the headset on and tap Allow.
  4. Type: vr menu
DONE
}

main
