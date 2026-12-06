#!/system/bin/sh
# Nexura Performance 1.5 — reversible UI responsiveness profile + diagnostics.
BASE=/data/adb/nexura_performance
LOG="$BASE/nexura.log"
BACKUP="$BASE/animation-scales.backup"
mkdir -p "$BASE"
chmod 0700 "$BASE" 2>/dev/null
log() { echo "[$(date '+%F %T' 2>/dev/null)] $*" >> "$LOG"; }
get_scale() {
  v=$(settings get global "$1" 2>/dev/null)
  case "$v" in ''|null|*[!0-9.]* ) echo "1.0";; *) echo "$v";; esac
}
wait_for_boot() {
  n=0
  while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$n" -lt 120 ]; do
    sleep 5
    n=$((n + 1))
  done
}
apply_ui_profile() {
  if [ ! -f "$BACKUP" ]; then
    {
      echo "window_animation_scale=$(get_scale window_animation_scale)"
      echo "transition_animation_scale=$(get_scale transition_animation_scale)"
      echo "animator_duration_scale=$(get_scale animator_duration_scale)"
    } > "$BACKUP"
    chmod 0600 "$BACKUP"
  fi
  settings put global window_animation_scale 0.5 >/dev/null 2>&1
  settings put global transition_animation_scale 0.5 >/dev/null 2>&1
  settings put global animator_duration_scale 0.5 >/dev/null 2>&1
  log "UI responsiveness profile applied: animation scales 0.5x (previous values backed up)."
}
log "Nexura Performance 1.5 starting."
wait_for_boot
apply_ui_profile
while true; do
  mem=$(awk '/MemAvailable:/ {print $2}' /proc/meminfo 2>/dev/null)
  swap=$(awk '/SwapFree:/ {print $2}' /proc/meminfo 2>/dev/null)
  zram=$(cat /sys/block/zram0/mm_stat 2>/dev/null | tr '\n' ' ')
  batt_temp=$(dumpsys battery 2>/dev/null | awk -F': ' '/temperature:/ {print $2; exit}')
  batt_level=$(dumpsys battery 2>/dev/null | awk -F': ' '/level:/ {print $2; exit}')
  log "MEM_AVAILABLE_KB=${mem:-n/a} SWAP_FREE_KB=${swap:-n/a} ZRAM=${zram:-n/a}"
  log "BATTERY_LEVEL=${batt_level:-n/a}% BATTERY_TEMP_RAW=${batt_temp:-n/a}"
  if [ -n "$mem" ] && [ "$mem" -lt 350000 ]; then log "NOTICE: low available memory; Android LMKD manages reclaim."; fi
  if [ -n "$batt_temp" ] && [ "$batt_temp" -ge 420 ]; then log "NOTICE: battery >=42C; reduce sustained heavy workload."; fi
  if [ -f "$LOG" ] && [ "$(wc -c < "$LOG" 2>/dev/null)" -gt 262144 ]; then tail -n 600 "$LOG" > "$LOG.tmp" && mv "$LOG.tmp" "$LOG"; fi
  sleep 900
done
