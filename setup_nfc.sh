#!/bin/bash
set -e

echo "Installing NFC dependencies..."

sudo apt update
sudo apt install -y \
    pcscd \
    pcsc-tools \
    libccid \
    swig \
    build-essential \
    python3-dev \
    libpcsclite-dev \
    python3-pyscard

echo "Blacklisting kernel NFC drivers (required for ACR122U)..."

sudo tee /etc/modprobe.d/blacklist-nfc.conf > /dev/null <<EOF
blacklist pn533_usb
blacklist pn533
blacklist nfc
EOF

sudo update-initramfs -u

echo "Enabling pcscd service..."

sudo systemctl enable pcscd
sudo systemctl restart pcscd

echo "NFC setup complete."
echo "Reboot is recommended if this machine has previously used pn533."