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

## Patch 0070 - attended handover interlock and production inventory
- Source: 0069 / commit 46cda862bce7. Production `generic_thermostat` instances: `climate.heizung_kuche` drives `switch.sonoff_12` using `sensor.temp_kueche_temperature`; `climate.heizung_wohnzimmer` drives `switch.sonoff_11` using `sensor.temp_wozi_temperature`. Both have `keep_alive: 3 minutes`, 0.1 K cold tolerance, 0 K hot tolerance and startup heat mode.
- Production group `switch.heizung_stellregler` combines Sonoff 11 and 12; `automation.heizung_pumpe_einschalten` and `automation.heizung_pumpe_ausschalten` switch `switch.lsc_1_heizung_pumpe` after 10 s group transitions. The production files were provided by the operator, not read live from production.
- Added independent manual `input_boolean.heating_handover_verified`, initialized OFF on restart, as a second **procedural** interlock. Both real-output automations now require BOTH it and `input_boolean.heating_control_enabled` ON. Neither is included in bulk enable. Handover verification must only be set after production writers have been disabled and checked. This is NOT cryptographic ownership enforcement and cannot detect external MQTT/physical commands.
- `binary_sensor.heating_cutover_technical_ready` reports numeric shadow inputs and available actuator state entities; it does NOT prove exclusive control or physical relay/pump behavior.
- Disabling either interlock prevents further new commands from these automations, including OFF commands. It is **not** an emergency stop and may leave physical outputs in their last state. Production handover and rollback require supervised manual control.
- Pending timers are cancelled when either interlock changes; the automation re-evaluates only while both are ON. Existing 120 s start and 5 s stop timing is unchanged.
- CUTOVER BLOCKED until a live inventory confirms no additional production writers, production thermostats are switched OFF and verified (including periodic keep-alive), both pump automations are disabled, the three actuator states are checked, and a rollback operator is present. No remote or automatic cutover is authorized by this patch.

## Patch 0071 - heating actuator entity staging
- Tasmota Sonoff-11 and Sonoff-12 are defined as MQTT switch entities on ha-test using verified inventory state topics and command topics, `optimistic: false` and `retain: false`. The entities are **writable**, even while both heating-control gates are OFF: a manual Home Assistant switch service call bypasses the heating automation gates. Do not manually toggle them while production owns the valves.
- LSC-1 pump is a UI-managed LocalTuya device. Device ID, local key, IP address, protocol version, and switch datapoint are NOT present in the source export. Configure it only through the installed LocalTuya integration on ha-test; never commit secrets or invent datapoint IDs. LocalTuya setup is a separate operator step, not completed by applying this patch.
- Confirm whether the production LocalTuya instance and ha-test can both maintain local connections without disrupting pump control. Do not force a second connection during heating operation if the device only supports one client.
- The technical-ready binary sensor remains OFF until all three entities are available; readiness does not prove exclusive ownership.
- Both heating gates remain initialized OFF; no automatic control, no production modifications and no live actuator test are authorized.

## Patch 0072 - ha-test pump entity naming and Tuya Local integration
- The test-system pump entity is `switch.lsc_1_heating_pump`, supplied by the UI-managed **Tuya Local** (`make-all/tuya-local`) integration. Its device name is `Heating pump switch`, and the operator confirmed an ON state, protocol 3.3 and switch DP1. Device ID, local key and IP are not stored in Git.
- The production pump entity **remains** `switch.lsc_1_heizung_pumpe` and is managed by production LocalTuya (`rospogrigio/localtuya`). Never rename it or use the test-system ID on production.
- All six references to the old pump ID in `config/packages/l0/heating_control.yaml` are replaced with the new test-system ID: real pump ON/OFF actions, state checks, technical readiness, and phase diagnostics.
- Historical references in the existing shadow package (`production_pump` metadata) and transition documentation intentionally continue to identify the production pump ID. These are not ha-test command targets.
- The Tuya Local device is configured in the HA UI, not provisioned by this patch. Its ON state alone does not prove long-term dual-connection stability with production LocalTuya. Observe both integrations for reconnects before any attended cutover.
- Both real-control gates remain OFF; no automatic or manual actuator switching is authorized by this patch.

## Patch 0073 - shadow reconciliation and pump monitoring
- The 0064 edge-only shadow pump ON/OFF automations and 0066 fail-close automation are replaced by **one** `heating_shadow_pump_reconcile` automation, triggered on raw-demand/input-readiness changes, HA start and every 30 seconds. This corrects the observed raw=ON / shadow=OFF state after restart or a missed edge.
- If sensor readiness is OFF, shadow pump demand is forced OFF without waiting. Otherwise shadow demand follows stable raw demand after 10 seconds in either direction. An interrupted timer is re-evaluated on the next periodic trigger; maximum recovery latency is roughly 40 seconds in normal HA scheduling.
- `binary_sensor.heating_shadow_pump_mismatch` flags a discrepancy lasting more than 45 seconds after the last raw-demand change; diagnostic only. The status card also shows the real LSC-1 pump state as read-only.
- **No physical actuator, Tasmota command, Tuya Local command, or cutover-gate change** is introduced. The existing real-control 120/5-second logic is untouched.
- Acceptance includes a restart with raw demand ON, loss-of-input fail-closed behavior if naturally observed, mismatch monitoring, and a read-only review of Tuya Local vs production LocalTuya connection stability.

## Patch 0074 - commissioning diagnostic package
- Source 0073, commit 3a54ee705b6e. The test system retains valve-first demand and pump 120 s start / 5 s stop delay; both real-output gates default OFF. No physical actuator command or real automation sequence is changed in this patch.
- Added read-only `sensor.heating_commissioning_status` and two valve switch-state mismatch binary sensors. Mismatch is checked only when both gates are ON and a demand has been stable for more than 30 s. It compares Tasmota electrical relay state, **not** physical valve travel, heating-water flow or pump hydraulic feedback.
- The diagnostic dashboard displays these status sensors but no new cutover controls. The existing `binary_sensor.heating_cutover_technical_ready` checks entity availability only, not ownership.
- **Cutover is not authorized by deployment or diagnostic PASS.** Productive generic thermostats have a 3-minute keep-alive, and pump automations depend on `switch.heizung_stellregler`. The operator must verify all writers are stopped and remain stopped for more than one keep-alive interval before handover.
- Tuya Local on ha-test and LocalTuya on production may contend for the same LSC-1 connection. Verify stable production control and have a manual recovery path before any physical test.
- Existing real controller limitations remain: no physical emergency stop on gate OFF, no guaranteed valve motion feedback, no safety-rated controller, no verified automatic recovery from actuator failures, and pump delays are not a hydraulic safety interlock. Physical commissioning requires attended observation and a separate GO decision.

## Patch 0075 - runtime fault visibility and controlled recovery preparation
- Source 0074, commit b8543cf3614a. At preparation time ha-test is the **active physical heating controller**, and both cutover gates are ON. **Never deploy this patch while it is controlling the plant.** Deployment restarts HA and the two gates default OFF; energized outputs may remain latched.
- New passive diagnostics: missing MQTT temperature input, unavailable Sonoff/Tuya actuator entity, and pump switch feedback differing from shared demand for more than start/stop delay plus 45 s. These are *observability checks*, not hydraulic safety sensors.
- Added persistent notification on detected fault while both gates are ON; no automatic physical shutdown or takeover. Existing valve and pump service-action sequences are unchanged.
- **KNOWN LIMITATIONS / BLOCKERS:** HA restart with outputs ON can strand pump/valves; lost network cannot guarantee a remote OFF command; `mode: restart` timing may restart on repeated triggers; a reported ON relay is not proof of flow. Do not call this patch fail-safe or authorize unattended operation based on diagnostics alone.
- Safe deployment prerequisite: under supervision return control to production or place all three physical outputs in a verified safe OFF state, keep a responsible operator present, confirm both gates OFF and no live heat demand relying on ha-test. Only then apply and deploy. Restore control through a separate supervised handover, not automatically.
- Fault response: inspect device state and logs, use local manual physical recovery as necessary, and follow the established single-owner rollback to production. Disabling gates only blocks *new* ha-test commands and is not an emergency stop.

## Patch 0076 - accelerated pump timing and EG HMI controls
- Source 0075, commit 5cfe3187c4bb. Test default for `input_number.heating_pump_start_delay` is 12 seconds (temporary, not hydraulic commissioning value). Return to **120 seconds** before normal long-term operation. The helper is initialized at 12 seconds after HA restart; restoring 120 in UI alone is not persistent across future restarts until the code default is restored in a later patch.
- EG kitchen and living room HMI `minus / current shadow target / plus` controls now adjust the existing English-named shadow target helpers in 0.5 C steps (16-24 C). Other rooms' lock controls remain unchanged. The previous EG climate simulation values are no longer the displayed target.
- Pump feedback fault timing now starts from the latest of raw demand and both cutover gate activations, avoiding a false fault when demand predates cutover. Alert message reports triggering entity and individual fault states instead of a stale aggregate.
- This does not fix HA restart with energized relays, connection loss, or guarantee physical fail-safe behavior. Installation requires a supervised all-OFF maintenance state with both gates OFF; do not deploy during active real heating.

## Patch 0077 - controlled heating reconciliation candidate
- Base: 0076 / 9f3f543d8228. Existing valve and pump automations gain periodic state reconciliation (120 s valves, 60 s pump). The pump start is elapsed-time based to prevent timer reset, and its default returns to 120 s; stop remains 5 s.
- Maintenance helper `input_boolean.heating_maintenance_mode` restores its previous state (no `initial`). During commissioning, set it ON before deploying. Both legacy gates remain temporarily as compatibility interlocks; they remain initialized OFF after restart until the final handover is validated. This is a staged handover, not completed cleanup.
- Do not rename live entity IDs or remove the old gates in this patch. Registry and cross-file migration require a separate supervised step. Tasmota topics remain unchanged.
- Unknown pump state does not force heating valves closed. No commands can be guaranteed during network failure. MQTT sensor invalidity and device feedback remain limitations. Maintenance shutdown attempts OFF for reachable ON devices every 30 s; unknown states require manual attention.
- The pump and valve periodic correction cannot prove physical flow or valve travel. Verify restart and fault scenarios before unattended use. Never deploy while the current controller is running physical heating.

## Patch 0079 handover update (2026-12-29)
- EG heating now runs on `ha-test` with maintenance-only gating and renamed active template entities. Normal operation accepted; controlled HA restart/recovery remains outstanding.
- The historical Phase 4 shadow/candidate descriptions above are retained as implementation history, not current operating instructions.
- Patch 0080 removes obsolete shadow pump comparison and HMI gate references without modifying physical control automations.
- Subsequent patches prioritize productive control of remaining functions on `ha-test`. Complete `raspberrypi` host/service replacement is separate.

## Patch 0081 attended ownership handover
- Disable duplicate production wall-switch/remote/motion automations before deploying the ungated ha-test equivalents. Do not disable Zigbee2MQTT broker or shared telemetry.
- Configure five Better Thermostat rooms only after six MQTT TRV entities are confirmed writable and available; set HMI entity IDs explicitly in HA Registry.
- Keep native bathroom TRV with its internal sensor; do not add Better Thermostat without an external sensor.
- Verify all shutter directions and stop command physically; restore production automation ownership on rollback before re-enabling production automations.

## Patch 0082 operational handover
- Cutover bulk arming, scripts and obsolete helper gates removed. All associated automations are permanently active on ha-test.
- Lotta window heating has direct heater control through its existing template switch; temperature sensor loss still triggers actuator OFF.
- Production duplicate writers must remain disabled; Raspberry Pi infrastructure migration is separate.
