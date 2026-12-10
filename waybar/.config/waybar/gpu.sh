#!/bin/sh
for dev in /sys/bus/pci/drivers/nvidia/0000:*; do
    [ -e "$dev/power/runtime_status" ] || continue
    if [ "$(cat "$dev/power/runtime_status")" = "active" ]; then
        nvidia-smi --query-gpu=utilization.gpu,temperature.gpu --format=csv,noheader,nounits 2>/dev/null \
            | head -n1 | awk -F', *' '{print $1"% <span color=\"#5A7A9A\">"$2"°</span>"}'
    else
        echo "zzz"
    fi
    exit 0
done
echo "off"
