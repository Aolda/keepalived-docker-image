#!/bin/bash

echo "=== Current Environment Variables ==="
env
echo "====================================="

if [ -n "$KEEPALIVED_INTERFACE_IP" ]; then
    echo "[Auto-Detect] Searching for interface with IP: $KEEPALIVED_INTERFACE_IP"

    FOUND_IFACE=$(ip -o addr show | grep "inet $KEEPALIVED_INTERFACE_IP/" | head -n 1 | awk '{print $2}')
    if [ -n "$FOUND_IFACE" ]; then
        echo "[Auto-Detect] Found interface: $FOUND_IFACE"
        

        export KEEPALIVED_INTERFACE=$FOUND_IFACE
    else
        echo "[Auto-Detect] Error: No interface found with IP $KEEPALIVED_INTERFACE_IP"
        echo "[Auto-Detect] Available interfaces:"
        ip -o addr show
    fi
else
    echo "[Auto-Detect] KEEPALIVED_INTERFACE_IP not set. Using default KEEPALIVED_INTERFACE."
fi


exec /container/tool/run "$@"
