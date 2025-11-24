
#!/usr/bin/env bash

CAFFEINE_STATE="$HOME/.cache/caffeine.lock"
STARTUP_SCRIPT="$HOME/.config/niri/startup.sh"

if [ -f "$CAFFEINE_STATE" ]; then
    # ===== Matikan Caffeine Mode =====
    rm -f "$CAFFEINE_STATE"
    pkill -f "swayidle -w"
    notify-send "Caffeine Mode" "Caffeine disabled — idle & suspend re-enabled"

    # Jalankan ulang konfigurasi swayidle normal dari startup.sh
    bash "$STARTUP_SCRIPT" &

else
    # ===== Aktifkan Caffeine Mode =====
    touch "$CAFFEINE_STATE"
    pkill -f "swayidle -w"
    notify-send "Caffeine Mode" "Caffeine enabled — system won't suspend or lock"

    # Jalankan swayidle dummy agar tidak ada suspend/lock
    swayidle -w &
fi
