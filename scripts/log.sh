#!/usr/bin/bash

cat /sys/class/drm/card*/device/pp_od_clk_voltage
cat /sys/class/drm/card*/device/power_dpm_force_performance_level

which ryzenadj

cat /sys/devices/system/cpu/amd_pstate/status

cat /sys/devices/system/cpu/cpufreq/boost
cat /sys/devices/system/cpu/cpufreq/policy*/boost

cat /sys/devices/system/cpu/smt/control

cat /sys/devices/system/cpu/cpu*/cpufreq/energy_performance_preference
cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor

sudo ryzenadj -i

# ----------

cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_available_governors
cat /sys/devices/system/cpu/cpu*/cpufreq/energy_performance_available_preferences

ASUS_ARMORY_WMI_BASE="/sys/class/firmware-attributes/asus-armoury/attributes"

ASUS_ARMORY_SLOW_WMI_PATH="${ASUS_ARMORY_WMI_BASE}/ppt_pl2_sppt/current_value"
ASUS_ARMORY_STAPM_WMI_PATH="${ASUS_ARMORY_WMI_BASE}/ppt_pl1_spl/current_value"
ASUS_ARMORY_FAST_WMI_PATH="${ASUS_ARMORY_WMI_BASE}/ppt_pl3_fppt/current_value"

cat $ASUS_ARMORY_FAST_WMI_PATH
cat $ASUS_ARMORY_SLOW_WMI_PATH
cat $ASUS_ARMORY_STAPM_WMI_PATH
