#!/bin/bash
set -e

ENV_FILE="/boot/armbianEnv.txt"

OVERLAYS="rk3318-box-cpu-hs rk3318-box-led-conf5 rk3318-box-wlan-ap6330"

echo "Configuring H96 Max front display..."

if [ -f "$ENV_FILE" ]; then
    if grep -q '^overlays=' "$ENV_FILE"; then
        sed -i "s|^overlays=.*|overlays=$OVERLAYS|" "$ENV_FILE"
    else
        echo "overlays=$OVERLAYS" >> "$ENV_FILE"
    fi
else
    mkdir -p /boot
    echo "overlays=$OVERLAYS" > "$ENV_FILE"
fi

echo "Front display overlay configuration:"
grep '^overlays=' "$ENV_FILE"
