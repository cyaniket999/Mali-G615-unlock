#!/system/bin/sh
MODDIR=${0%/*}
sleep 15

COOLING="/sys/class/thermal/cooling_device2/cur_state"
MAX_FREQ="/sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali/max_freq"

while true; do
    if [ -f "$MODDIR/disable" ]; then
        if [ "$(cat $COOLING)" != "47" ]; then
            echo 47 > "$COOLING"
        fi
        if [ "$(cat $MAX_FREQ)" != "601000000" ]; then
            echo 601000000 > "$MAX_FREQ"
        fi
        sleep 5
        continue
    fi

    if [ "$(cat $COOLING)" != "0" ]; then
        echo 0 > "$COOLING"
    fi
    if [ "$(cat $MAX_FREQ)" != "1400000000" ]; then
        echo 1400000000 > "$MAX_FREQ"
    fi
    sleep 10
done