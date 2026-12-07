#!/bin/sh
set -eu
CONTAINER="${1:-home-assistant-2025-10}"
OUTPUT="${2:-phase4-heating-inventory.txt}"
PATTERN='kueche|küche|kitchen|wohnzimmer|living_room|living room|fussboden|fußboden|floor.?heating|heizkreis|stellantrieb|circulation|umwaelz|umwälz|pumpe|pump'
{
  echo "===== PHASE 4 HEATING INVENTORY ====="
  date -Iseconds
  echo "Container: $CONTAINER"
  echo
  docker exec "$CONTAINER" sh -c "
    echo '===== 1. CONFIG REFERENCES ====='
    grep -RniE '$PATTERN' /config/configuration.yaml /config/automations.yaml /config/scripts.yaml /config/scenes.yaml /config/config_packages /config/includes 2>/dev/null || true
    echo
    echo '===== 2. COMPLETE MATCHING YAML FILES ====='
    find /config/config_packages /config/includes -maxdepth 6 -type f \( -name '*.yaml' -o -name '*.yml' \) 2>/dev/null |
    while IFS= read -r file; do
      if grep -qiE '$PATTERN' \"\$file\"; then
        echo
        echo \"===== FILE: \$file =====\"
        cat \"\$file\"
      fi
    done
    echo
    echo '===== 3. ENTITY REGISTRY ====='
    grep -oiE '.{0,180}\"entity_id\":\"[^\"]*(kueche|kitchen|wohnzimmer|living_room|heiz|pump|pumpe)[^\"]*\".{0,300}' /config/.storage/core.entity_registry 2>/dev/null | sort -u || true
    echo
    echo '===== 4. DEVICE REGISTRY ====='
    grep -oiE '.{0,240}(kueche|kitchen|wohnzimmer|living_room|heizkreis|stellantrieb|pump|pumpe).{0,600}' /config/.storage/core.device_registry 2>/dev/null | sort -u || true
    echo
    echo '===== 5. MQTT/TASMOTA/SHELLY REFERENCES ====='
    grep -RniE '(cmnd/POWER|stat/POWER|tele/SENSOR|zigbee2mqtt|shelly|sonoff|tasmota).*(heiz|pump|pumpe)|(heiz|pump|pumpe).*(cmnd/POWER|stat/POWER|tele/SENSOR|zigbee2mqtt|shelly|sonoff|tasmota)' /config/configuration.yaml /config/automations.yaml /config/scripts.yaml /config/config_packages /config/includes 2>/dev/null || true
  "
} > "$OUTPUT"
printf 'Wrote %s\n' "$OUTPUT"
