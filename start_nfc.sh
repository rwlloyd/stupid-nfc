#!/bin/bash

echo "Starting PCSC service..."
sudo systemctl restart pcscd

echo "Waiting for ACR122U reader..."

while true; do
    if pcsc_scan -n 2>/dev/null | grep -q "ACS ACR122U"; then
        echo "Reader detected."
        break
    fi
    sleep 1
done

echo "Starting NFC Python reader..."
python3 continuous_nfc_reader.py