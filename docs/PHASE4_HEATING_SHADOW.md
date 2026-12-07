# Phase 4 heating shadow mode

## Production mapping
- Living Room sensor: `sensor.living_room_temperature_mqtt`
- Living Room production actuator: `switch.sonoff_11`
- Kitchen sensor: `sensor.kitchen_temperature_mqtt`
- Kitchen production actuator: `switch.sonoff_12`
- Production pump: `switch.lsc_1_heizung_pumpe`

## Shadow behavior
- targets start at 21.5 °C and are adjustable from 16 to 24 °C in 0.5 K steps
- demand starts at target minus 0.1 K
- demand remains latched through the 0.1 K band and stops at target
- pump demand turns on after 10 seconds of any room demand
- pump demand turns off after 10 seconds without any room demand
- no production actuator or pump command is sent

## Observation entities
```text
binary_sensor.kitchen_heating_shadow_demand
binary_sensor.living_room_heating_shadow_demand
binary_sensor.heating_shadow_raw_pump_demand
input_boolean.heating_shadow_pump_demand
```

## Acceptance
Observe at least several representative heating cycles. Compare timestamps against the production entities and record false starts, missed demand, pump lead/lag, sensor unavailability, and restart behavior.

## Security
`phase4-heating-actuators.txt` contains a LocalTuya key and must stay outside Git. Run `tools/protect_phase4_inventory.ps1` before staging Patch 0064.
