#!/system/bin/sh
BASE=/data/adb/nexura_performance
LOG="$BASE/nexura.log"
mkdir -p "$BASE"
chmod 0700 "$BASE" 2>/dev/null
log() { echo "[$(date '+%F %T' 2>/dev/null)] $*" >> "$LOG"; }
log 'Nexura Performance 1.5 started; diagnostics-only mode.'
sleep 90
while true; do
  mem=$(awk '/MemAvailable:/ {print $2}' /proc/meminfo 2>/dev/null)
  swap=$(awk '/SwapFree:/ {print $2}' /proc/meminfo 2>/dev/null)
  zram=$(cat /sys/block/zram0/mm_stat 2>/dev/null | tr '\n' ' ')
  batt_temp=$(dumpsys battery 2>/dev/null | awk -F': ' '/temperature:/ {print $2; exit}')
  batt_level=$(dumpsys battery 2>/dev/null | awk -F': ' '/level:/ {print $2; exit}')
  log "MEM_AVAILABLE_KB=${mem:-n/a} SWAP_FREE_KB=${swap:-n/a} ZRAM=${zram:-n/a}"
  log "BATTERY_LEVEL=${batt_level:-n/a}% BATTERY_TEMP_RAW=${batt_temp:-n/a}"
  if [ -n "$mem" ] && [ "$mem" -lt 350000 ]; then log 'NOTICE: low available memory; Android LMKD manages reclaim.'; fi
  if [ -n "$batt_temp" ] && [ "$batt_temp" -ge 420 ]; then log 'NOTICE: battery >=42C; reduce sustained heavy workload.'; fi
  if [ -f "$LOG" ] && [ "$(wc -c < "$LOG" 2>/dev/null)" -gt 262144 ]; then tail -n 600 "$LOG" > "$LOG.tmp" && mv "$LOG.tmp" "$LOG"; fi
  sleep 900
done
