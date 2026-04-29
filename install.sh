#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
INSTALL_DIR="/usr/local/bin"

MISSING=()
for cmd in ffmpeg xclip pactl python3; do
  command -v "$cmd" &>/dev/null || MISSING+=("$cmd")
done

if (( ${#MISSING[@]} )); then
  echo "Missing required commands: ${MISSING[*]}"
  echo "Install them first, for example: sudo apt install ffmpeg xclip pulseaudio-utils python3"
  exit 1
fi

echo "Installing simple-stt to ${INSTALL_DIR}..."
sudo install -m 755 "${SCRIPT_DIR}/src/simple-stt" "${INSTALL_DIR}/simple-stt"
sudo install -m 755 "${SCRIPT_DIR}/src/simple-stt-stop" "${INSTALL_DIR}/simple-stt-stop"
sudo install -m 755 "${SCRIPT_DIR}/src/simple-stt-setup" "${INSTALL_DIR}/simple-stt-setup"

echo ""
echo "Installed."
echo ""
echo "Next:"
echo "  simple-stt --setup"
echo ""
echo "Optional STT config:"
echo "  export OPENAI_API_KEY=..."
echo "  # or"
echo "  export SIMPLE_STT_COMMAND='your-transcriber-command'"
