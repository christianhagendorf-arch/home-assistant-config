# Production target matrix
## Phase 3
Everyday functions are accepted or intentionally read-only.
## Lotta window heating
Canonical: `climate.lotta_window_heating`, `sensor.lotta_window_temperature_mqtt`, `sensor.lotta_window_humidity_mqtt`. Duplicate `_3` entities removed.
## Phase 4
Kitchen and Living Room floor heating remain simulated previews; shared pump mapping is open. Cutover helpers remain through stable production migration.

## Combined Patch 0067/0068
Real heating control candidate is deployed **disabled** on ha-test. Ownership and physical cutover remain blocked pending production inventory and safety acceptance.

## Patch 0079 accepted runtime state
- EG kitchen and living-room valves and LSC-1 pump are controlled by `ha-test`; maintenance mode is the only heating interlock.
- Template entity registry was manually reconciled to `binary_sensor.kitchen_heating_demand`, `binary_sensor.living_room_heating_demand`, `binary_sensor.heating_pump_demand`, `binary_sensor.heating_inputs_ready`.
- Normal operation observed: kitchen demand on, living room off, Sonoff 12 on, Sonoff 11 off, pump on, runtime `no_detected_fault`.
- HA restart/recovery remains to be accepted. Other control ownership must be verified per function before removing cutover gates.
