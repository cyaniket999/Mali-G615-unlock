#!/system/bin/sh
MODDIR=${0%/*}

until [ "$(getprop sys.boot_completed)" = "1" ]; do
    sleep 2
done
sleep 5

MALI_DIR="/sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali"
LIMIT_TABLE="/proc/gpufreqv2/limit_table"
STATE=""

while true; do
    [ -f "$MODDIR/remove" ] && exit 0

    if [ -f "$MODDIR/disable" ]; then
        if [ "$STATE" != "off" ]; then
            echo "set 4 13 -1" > "$LIMIT_TABLE" 2>/dev/null
            echo 47 > /sys/class/thermal/cooling_device2/cur_state 2>/dev/null
            echo 601000000 > "$MALI_DIR/max_freq" 2>/dev/null
            echo 50 > "$MALI_DIR/polling_interval" 2>/dev/null
            echo 0 > /sys/module/ged/parameters/ged_smart_boost 2>/dev/null
            STATE="off"
        fi
        sleep 3
        continue
    fi

    if [ "$STATE" != "on" ]; then
        echo 218000000 > "$MALI_DIR/min_freq" 2>/dev/null
        echo 15 > "$MALI_DIR/polling_interval" 2>/dev/null
        echo 1 > /sys/module/ged/parameters/ged_smart_boost 2>/dev/null
        STATE="on"
    fi

    echo "set 4 -1 -1" > "$LIMIT_TABLE" 2>/dev/null
    echo 0 > /sys/class/thermal/cooling_device2/cur_state 2>/dev/null
    echo 1400000000 > "$MALI_DIR/max_freq" 2>/dev/null
    sleep 5
done
