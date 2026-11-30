#!/system/bin/sh

until [ "$(getprop sys.boot_completed)" = "1" ]; do
    sleep 2
done
sleep 5

MALI_DIR="/sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali"
LIMIT_TABLE="/proc/gpufreqv2/limit_table"

for p in /sys/devices/system/cpu/cpufreq/policy*; do
    cat "$p/cpuinfo_min_freq" > "$p/scaling_min_freq" 2>/dev/null
    cat "$p/cpuinfo_max_freq" > "$p/scaling_max_freq" 2>/dev/null
    echo 500 > "$p/schedutil/up_rate_limit_us" 2>/dev/null
done

echo 218000000 > "$MALI_DIR/min_freq" 2>/dev/null
echo 1400000000 > "$MALI_DIR/max_freq" 2>/dev/null
echo 15 > "$MALI_DIR/polling_interval" 2>/dev/null
echo 1 > /sys/module/ged/parameters/ged_smart_boost 2>/dev/null

while true; do
    echo "set 4 -1 -1" > "$LIMIT_TABLE" 2>/dev/null
    echo 0 > /sys/class/thermal/cooling_device2/cur_state 2>/dev/null
    echo 1400000000 > "$MALI_DIR/max_freq" 2>/dev/null
    sleep 5
done
