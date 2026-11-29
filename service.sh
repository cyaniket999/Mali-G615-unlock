#!/system/bin/sh
MODDIR=${0%/*}

until [ "$(getprop sys.boot_completed)" = "1" ]; do
    sleep 2
done
sleep 5

MALI_DIR="/sys/devices/platform/soc/13000000.mali/devfreq/13000000.mali"
COOLING=""

for cd in /sys/class/thermal/cooling_device*; do
    if grep -qiE "gpu|mali" "$cd/type" 2>/dev/null; then
        COOLING="$cd/cur_state"
        break
    fi
done
[ -z "$COOLING" ] && [ -e "/sys/class/thermal/cooling_device2/cur_state" ] && COOLING="/sys/class/thermal/cooling_device2/cur_state"

write_val() {
    [ -e "$1" ] || return
    if [ "$(cat "$1" 2>/dev/null)" != "$2" ]; then
        chmod 644 "$1" 2>/dev/null
        echo "$2" > "$1" 2>/dev/null
    fi
}

while true; do
    [ -f "$MODDIR/remove" ] && break

    if [ -f "$MODDIR/disable" ]; then
        write_val "$COOLING" "47"
        write_val "$MALI_DIR/max_freq" "601000000"
        write_val "$MALI_DIR/polling_interval" "50"
        write_val "/sys/module/ged/parameters/boost_gpu_enable" "0"
        write_val "/sys/module/ged/parameters/ged_boost_enable" "0"
        for p in /sys/devices/system/cpu/cpufreq/policy*; do
            write_val "$p/schedutil/up_rate_limit_us" "0"
        done
        sleep 10
        continue
    fi

    # GPU range (218 MHz idle -> 1.4 GHz peak) with fast 15ms response
    write_val "/proc/gpufreqv2/fix_target_opp_index" "-1"
    write_val "$MALI_DIR/min_freq" "218000000"
    write_val "$MALI_DIR/max_freq" "1400000000"
    write_val "$MALI_DIR/polling_interval" "15"
    write_val "$COOLING" "0"

    # MediaTek GED smart scaling
    write_val "/sys/module/ged/parameters/boost_gpu_enable" "1"
    write_val "/sys/module/ged/parameters/ged_boost_enable" "1"
    write_val "/sys/module/ged/parameters/ged_smart_boost" "1"

    # CPU frequencies
    for p in /sys/devices/system/cpu/cpufreq/policy*; do
        min_f=$(cat "$p/cpuinfo_min_freq" 2>/dev/null)
        max_f=$(cat "$p/cpuinfo_max_freq" 2>/dev/null)
        [ -n "$min_f" ] && write_val "$p/scaling_min_freq" "$min_f"
        [ -n "$max_f" ] && write_val "$p/scaling_max_freq" "$max_f"
        write_val "$p/schedutil/up_rate_limit_us" "500"
    done

    sleep 10
done
