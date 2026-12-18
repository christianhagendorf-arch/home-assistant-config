# Production transition plan
## Current phase
**Phase 3 is closed after Patch 0062. Phase 4 is active.**
## Closure
- Superseded simulations and duplicate Lotta `_3` window sensors are removed.
- Canonical Lotta window sensors and all cutover helpers remain.
- Only Kitchen/Living Room floor-heating previews remain for Phase 4.
- Actual Lotta heating uses `var(--state-light-active-color)`; AUTO blue, off grey, fault red.
## Phase 4
Map sensors, actuators, shared pump, hysteresis, minimum times, lead/lag, failure/restart behavior, shadow mode, cutover and rollback.

## Combined Patch 0067/0068: real control candidate (disabled)
- Source: accepted Patch 0066, commit ac019ec26530.
- Controller: `ha-test`; physical endpoints (from 0064 mapping): kitchen `switch.sonoff_12`, living room `switch.sonoff_11`, shared pump `switch.lsc_1_heizung_pumpe`. Mapping still requires live entity and physical-output verification before handover.
- Inputs: both MQTT temperatures numeric, per-room shadow demand with 0.1 K hysteresis; invalid input closes both valve outputs while control is enabled.
- Output sequence: pump requested ON first; provisional 10 s lead before valve commands; valves follow room demand. On no valid demand, both valves OFF, provisional 60 s pump overrun, then pump OFF.
- Gate: `input_boolean.heating_control_enabled` defaults OFF after restart, is not included in bulk cutover and cannot be enabled by bulk scripts. When OFF, the new automation sends **no** physical commands, including no forced OFF, because production may own the devices.
- Startup: gate OFF; operator must confirm single-controller ownership and explicitly enable after restart.
- Rollback: disable the test gate and restore the production controller under attended supervision; do not assume turning off the gate de-energizes physical outputs.
- OPEN / BLOCKING before real enable: verify actual switch entity IDs and on/off polarity; enumerate and disable every production writer; prove pump hydraulics (minimum on/off, pump lead/lag, anti-short-cycle, valve travel and flow protection); confirm HA restart/network/MQTT loss behavior, actuator availability, manual overrides, physical fail states, and rollback. The 10 s and 60 s durations are **provisional design values**, not validated requirements.
- Do not run live actuator tests, enable the gate, or treat this as production-cutover acceptance until the open items are resolved.

## Patch 0069 - valve-first timing and pump coordination
- Source baseline: 0067, bd63140563c7. Thermoelectric normally-closed valves; shared pump; bypass confirmed by owner. Physical mapping confirmed by owner.
- Valves follow shadow room demand immediately; pump starts after 120 s of uninterrupted shared demand, stops 5 s after final demand clears. Both durations are adjustable via helpers (0-300 s / 0-60 s). A new room demand during the stop delay cancels pump shutdown. A demand shorter than the start delay does not start the pump.
- No additional minimum ON/OFF time is imposed. Pump flow and relay switching remain to be verified during attended cutover.
- Current shadow design conservatively requires both room temperature inputs to be valid; if either is invalid, both outputs are closed while gate is ON. This limitation is intentional pending independently validated per-room fail-safe behavior.
- On restart the real-control gate is OFF. While OFF, this package sends no physical commands. Turning gate OFF does not stop already energized outputs: a coordinated owner handover and rollback remain mandatory.
- Live pump-state sensing is used for phase indication, not proof of hydraulic flow. The HA automation engine is not a safety-rated controller.
- BLOCKED: live actuator switching, production-writer exclusion, relay failure tests, pump hydraulic proof, and rollback drill.
