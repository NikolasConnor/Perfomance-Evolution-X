#!/system/bin/sh
BASE=/data/adb/nexura_performance
BACKUP="$BASE/animation-scales.backup"
if [ -f "$BACKUP" ]; then
  while IFS='=' read -r key value; do
    case "$key" in
      window_animation_scale|transition_animation_scale|animator_duration_scale)
        settings put global "$key" "$value" >/dev/null 2>&1
        ;;
    esac
  done < "$BACKUP"
fi
rm -rf "$BASE"
