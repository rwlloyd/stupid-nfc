# stupid-nfc

Basic steps to get an ACR122u USB NFC reader installed and configured on Ubuntu 22:

Make executable:

````chmod +x setup_nfc.sh````

run with:

````./setup_nfc.sh````

Reboot (if first time ever using ACR122U)

Then either:

Make executable:

````chmod +x setup_nfc.sh````

````./start_nfc.sh````

Or enable the systemd service once.

Then plug in the reader.

Test functionality from the terminal using:

````pcsc_scan````

---

## (Recommended) Proper Production Method — Systemd Service

If this is going into PhenAIx long-term, better to auto-start at boot.

Create:

````sudo nano /etc/systemd/system/phenaix-nfc.service````

Paste:

```
[Unit]
Description=PhenAIx NFC Reader
After=pcscd.service
Requires=pcscd.service

[Service]
Type=simple
User=work
WorkingDirectory=/home/work/dev/PhenAIx
ExecStart=/usr/bin/python3 /home/work/dev/PhenAIx/continuous_nfc_reader.py
Restart=always

[Install]
WantedBy=multi-user.target
```

Then:

sudo systemctl daemon-reload
sudo systemctl enable phenaix-nfc.service
sudo systemctl start phenaix-nfc.service