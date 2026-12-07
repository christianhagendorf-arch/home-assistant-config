# Phase 4 heating discovery

## Scope
Read-only inventory before any target actuator or circulation-pump implementation:

- Kitchen floor-heating room sensor and actuator
- Living Room floor-heating room sensor and actuator
- shared circulation-pump relay
- existing production automations, scripts, hysteresis, delays, minimum times, restart behavior, manual override, and rollback

## Production query
Run on the production Raspberry Pi from any directory:

```bash
cd ~/home-assistant
bash /path/to/collect_phase4_heating_inventory.sh home-assistant-2025-10 phase4-heating-inventory.txt
```

Attach `phase4-heating-inventory.txt` without editing it.

## Home Assistant state query
Run in production Home Assistant under Developer Tools > Template:

```jinja
{% set terms = ['kueche','küche','kitchen','wohnzimmer','living_room','heiz','pump','pumpe'] %}
{% for s in states if terms | select('in', s.entity_id | lower) | list | count > 0 %}
{{ s.entity_id }} = {{ s.state }}
  friendly_name={{ state_attr(s.entity_id, 'friendly_name') }}
  device_class={{ state_attr(s.entity_id, 'device_class') }}
  unit={{ state_attr(s.entity_id, 'unit_of_measurement') }}
{% endfor %}
```

Save as `phase4-heating-states.txt`.

## Required decisions after inventory
- authoritative room-temperature sensor per room
- actuator entity/topic and active polarity per heating loop
- pump entity/topic and active polarity
- request hysteresis and minimum actuator on/off times
- pump lead before valve demand and lag after final demand
- behavior for unavailable sensor, unavailable actuator, unavailable pump, Home Assistant restart, MQTT restart, and power recovery
- manual override and maximum override duration
- exact production ownership to disable during attended cutover

## Phase 4 gate
No target actuator or pump command is implemented until the inventory is reviewed. The first implementation is shadow mode only and compares calculated target demand against production behavior.
