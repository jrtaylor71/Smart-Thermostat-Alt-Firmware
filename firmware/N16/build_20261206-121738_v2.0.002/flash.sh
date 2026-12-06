#!/bin/bash
# Flash script for ESP32-S3 Simple Thermostat
# Usage: ./flash.sh [port]
# Default port: /dev/ttyACM0

PORT=/dev/ttyACM0
SCRIPT_DIR="/home/jonnt/Documents/Smart-Thermostat-Alt-Firmware"

BOOTLOADER_FILE="smart-therm-alt-bootloader_v2.0.002_20261206-121738.bin"
PARTITIONS_FILE="smart-therm-alt-partitions_v2.0.002_20261206-121738.bin"
FIRMWARE_FILE="smart-therm-alt-firmware_v2.0.002_20261206-121738.bin"

echo "[FLASH] Using port: "
echo "[FLASH] Flashing ESP32-S3 from ELF file..."

esptool.py --chip esp32s3 --port "" --baud 460800 --before default_reset --after hard_reset write_flash -z     --flash_mode dio --flash_freq 80m --flash_size 16MB     0x0 "/"     0x8000 "/"     0xe000 ""     0x10000 "/"

if [ 0 -eq 0 ]; then
    echo "[FLASH] Successfully flashed!"
else
    echo "[FLASH] Flashing failed!"
    exit 1
fi
