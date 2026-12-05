# Production transition plan

## Purpose
This document is the active, context-independent Phase-2 plan for moving from the current production Home Assistant to the target system. Existing generated inventories and historical roadmap files remain unchanged.

## Operating rules
- One authoritative writer per actuator.
- Friendly names never prove a physical mapping.
- UI-managed integrations require exact target entity IDs before implementation.
- Heating, pump, Aquarium, window heating, and shutter writes require explicit safety evidence and rollback.
- Temporary light cutover helpers remain while production and `ha-test` run in parallel.

## Phase 2 - Evidence and scope

### Patch 0046
- Establish this transition plan without rewriting existing context-sensitive documentation.
- Freeze evidence requirements and the implementation sequence below.

### Evidence required for Lotta and Lene lighting
- exact target entity IDs after Magic Home / Tuya Local setup
- proof for `light.led_rgbw_2`, `light.bulb_1`, and `light.led_rgbw_3`
- availability and restart recovery
- complete production automations, scripts, and scenes
- event payloads for `sonoff_zbminir2_dg1`, `osram_switch_1`, and `sonoff-9`
- attended takeover order and rollback

### Evidence required for EG everyday functions
- entity registry export for candidate lights, switches, plugs, and sensors
- production automation/script/scene export
- MQTT state, command, availability, payload, and retain behavior
- local-control and restart behavior
- washer/dryer thresholds, notifications, and immediate-restart trace

### Safety classifications required
- Aquarium: decorative light or life-support-related load; safe state after controller, broker, and power failure
- Lotta window heating: actuator, authoritative sensors, maximum setpoint, hysteresis, runtime limits, unavailable-sensor behavior, and production owner
- EG heating/pump: floor-heating actuators, pump relay, room sensors, heat-demand logic, minimum runtime, overrun, restart behavior, and rollback

## Phase 3 - Remaining everyday entities
- **0047:** Lotta/Lene main lights, Lotta table lamp, and physical controls after evidence is complete.
- **0048:** Kitchen/Living Room environmental telemetry and mapped non-heating EG lights/switches.
- **0049:** Utility room, guest bathroom, washer/dryer status and notifications.
- **0050:** Daily-use Garden functions; Kinderhaus and seasonal decoration remain post-cutover unless promoted.

Exit gate:
- every handover-blocking daily function is real
- no handover-blocking simulation remains in the normal HMI
- every writable function has one owner and tested rollback

## Phase 4 - EG heating and circulation pump
- **0051:** exact mapping and read-only telemetry
- **0052:** shadow-mode heat/pump demand for at least one full heating cycle, preferably 24-48 hours
- **0053:** attended actuator and pump cutover
- **0054:** stabilization, notifications, and real HMI setpoint controls

## Phase 5 - Cutover readiness
- **0055:** production-readiness audit
- **0056:** cutover candidate, final source export, immutable tag, runbook, and go/no-go criteria

## Phase 6 - Handover and hardening
- **0057:** controlled production handover
- **0058:** observation, hardening, cutover-helper removal, archive, and backup/restore retest

## Explicit exclusions until evidence exists
- unknown Gosund, SWA11, Maxcio, Sonoff, and LED-controller records
- writable radiator TRVs
- writable office/bedroom shutters
- Aquarium and Lotta window-heating control
- EG floor-heating or circulation-pump commands

## Phase-2 exit checklist
- [ ] Every normal-HMI simulation is classified.
- [ ] Every production automation is migrate, replace, retire, or post-cutover.
- [ ] Every UI-managed target entity has an exact ID or setup gate.
- [ ] Every writable function has a cutover gate and rollback.
- [ ] Aquarium and window-heating safety classification is complete.
- [ ] EG heating actuators, sensors, and pump are mapped.
- [ ] Unknown devices are mapped or excluded.
