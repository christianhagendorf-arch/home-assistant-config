# Home Assistant dashboard roadmap

## Current objective
Reach a production-cutover candidate through controlled phases: stabilize navigation and HMI, complete the target inventory, migrate remaining everyday entities, implement and shadow-test EG heating and pump control, then execute a reversible production handover.

## Status after Patch 0079 (2026-12-29)
- EG kitchen/living-room heating and shared pump are actively controlled by `ha-test`; normal-operation diagnostics passed.
- Heating restart/recovery acceptance is still open. Do not mark Phase 4 fully closed until tested.
- Remaining room controls, radiator setpoints, covers, physical inputs and appliance automations are migrated to active `ha-test` ownership in grouped, attended patches.
- Full replacement of `raspberrypi` (services, host and infrastructure) is a separate project step, not a prerequisite for completing individual control migrations.
- After control migration: remove superseded simulation logic; then perform smartphone-first HMI harmonization (color semantics for lights/heating/laundry, spacing, controls, detail views).

## Active transition phases
1. **Phase 1 - HMI and navigation stability:** restore the DG view, align Garden, Lotta window heating, and locked shutter controls, and enforce dashboard structure checks.
2. **Phase 2 - Target inventory:** maintain a finite production-to-target matrix for every everyday function, integration, automation, and remaining simulation.
3. **Phase 3 - Remaining everyday entities:** migrate required lights, switches, sensors, local controls, and garden functions while preserving attended cutover gates.
4. **Phase 4 - EG heating:** deliver telemetry, shadow-mode demand calculation, attended actuator/pump cutover, and stabilization as separate acceptance gates.
5. **Phase 5 - Cutover readiness:** require clean configuration/logs, no critical simulation in the normal HMI, tested backup/restore, and a documented rollback window.
6. **Phase 6 - Production handover and hardening:** freeze the former production controller, activate the target, observe critical cycles, then remove temporary cutover helpers only after stability is proven.

## Cutover boundary
- The cutover does not require detail pages, RGB presets, advanced charts, theme switching, or comfort scenes.
- It does require every production-critical function to be real, observable, restart-safe, rollback-capable, and owned by exactly one controller.
- Temporary light cutover helpers remain until the final handover/hardening phase; they are not removed during parallel operation.

## Simulated design phase

1. Maintain and regression-test EG.
2. Complete and accept OG.
3. Implement and accept DG.
4. Implement and accept Garden.
5. Apply global design insights consistently to all views.
6. Run smartphone full-house acceptance, desktop regression, manual Light/Dark theme checks, navigation, console, deployment, rollback, and source-export checks.
7. Keep the visible theme switch out of the HMI until its scope and behavior are explicitly resolved.

## Merge baseline

After full-house acceptance, create a final source export, review `docs/DESIGN_BACKLOG.md`, and merge `feature/living-room-pilot` to `main`. `main` then represents the complete simulated and recoverable HMI baseline.

## Real integration branches

Do not develop real integrations directly on `main`.

1. Create `feature/mqtt-readonly-baseline`.
2. Connect `ha-test` to MQTT broker `192.168.178.16` with read-only or harmless sensor data first.
3. Inventory topics and prevent duplicate actuator control or production automations.
4. Document room-by-room heating architecture before climate migration.
5. Start real entity migration with `feature/living-room-real-entities`.
6. Migrate further rooms and floors on separately tested feature branches.

Living room and kitchen use floor-heating actuators connected through Sonoff Mini devices and circulation-pump logic. Rooms with external room sensors and radiator TRVs are Better Thermostat candidates. The HMI remains independent of the final climate backend.

## Later detail phase

Evaluate detail sliders, RGB presets, HVAC modes, cover position, Lotta window heating, office pinboard/platform, popup components, reusable templates, and technical-dashboard components after the main house controls and real entity behavior are stable.


## Patch 0026 merge preparation

- The complete simulated house HMI is accepted through Patch 0025.
- Patch 0026 adds the immutable baseline description, merge checklist, and pull-request template.
- After the checklist is complete, merge `feature/living-room-pilot` to `main`.
- Create `feature/mqtt-readonly-baseline` from updated `main`; never experiment with real MQTT or entity controls directly on `main`.

## MQTT read-only baseline

Patch 0027 validates the broker, bridge, and two nearby temperature sensors without changing production or controlling devices. The first accepted data sources are Arbeitszimmer and Schlafzimmer temperature, battery, and linkquality. Broker hardening remains a separate production-migration security phase.

## Patch 0028 infrastructure baseline

- Persist only the narrow `ha-test` Docker-network exception to production MQTT TCP/1883.
- Keep the existing block for every other port and protocol to `192.168.178.16`.
- Maintain `docs/MQTT_INVENTORY.md` as the migration source of truth.
- Do not harden or reconfigure production Mosquitto, Zigbee2MQTT, or production Home Assistant in this patch.
- Continue read-only inventory before selecting any writable pilot entity.

## Patch 0029 inventory expansion

- Capture Zigbee2MQTT bridge devices and retained Home Assistant discovery messages read-only.
- Generate a redacted physical/logical device inventory in Markdown and CSV.
- Review command-topic presence and assign migration ownership before selecting a writable pilot.
- Do not add runtime entities, Discovery, broker changes, or device commands in this patch.

## Patch 0030 Tasmota inventory expansion
- Inventory non-Zigbee MQTT devices, especially Tasmota devices, without publishing commands from `ha-test`.
- Correlate reviewed Tasmota status/telemetry captures with Home Assistant MQTT metadata.
- Record state, telemetry, availability, and command-topic candidates in `docs/MQTT_TASMOTA_INVENTORY.md`.
- Keep production ownership for all writable topics until a separately reviewed migration patch selects one harmless pilot and documents rollback.
- Include the Patch 0030 inventory document and both export tools in future source exports.

## Patch 0031 documentation and writable-pilot readiness
- Add `docs/README.md` as the documentation entry point and archive completed one-time merge documents.
- Add `docs/MQTT_MIGRATION_PLAN.md` with entry gates, candidate classes, exclusions, and evidence required for the first writable pilot.
- Do not publish MQTT commands or change runtime configuration in Patch 0031.
- Implement one writable pilot in the next patch only after physical mapping, production ownership, retained behavior, and rollback are complete.

## Patch 0032 level taxonomy and room migration foundation
- Replace package directories `ground_floor`, `first_floor`, and `second_floor` with `l0`, `l1`, and `l2`.
- Replace technical dashboard paths with `l0`, `l1`, and `l2` while keeping the visible titles `EG`, `OG`, and `DG`.
- Establish English code naming and room-by-room migration without separate room documents.
- Preserve existing entity IDs to avoid unrelated breaking changes.
- Continue with the office room migration in Patch 0033 after the remaining room inventory and automation review is complete.
## Patch 0033 office real-state migration
- Replace office light, temperature, humidity, heating-status, and shutter simulations in the HMI with real entities.
- Keep the production Home Assistant fully operational in parallel; the physical multi-toggle automation remains production-owned until a separate cutover.
- Keep office heating and shutter control read-only.
- Use the locally configured Magic Home entity for the bedroom light dependency.
## Patch 0034 bedroom migration and deployment hardening
- Replace bedroom light, shutter, temperature, and humidity simulations with real entities; remove the nonexistent simulated bedroom heating.
- Install the office/bedroom wall-switch sequence on `ha-test`, disabled by default until the production automations are disabled for an attended cutover.
- Add `-DeployCurrent`, legacy-package cleanup with backup/rollback coverage, and duplicate package-name validation.

## Patch 0034 runtime correction
- Align the dashboard with the English Overkiz and Magic Home entity IDs.
- Restore the agreed compact `-`/`+` dimmer pattern for the office platform and bedroom RGBW light.
- Initialize migrated Tasmota power states once after Home Assistant start.

## Patch 0034 final acceptance correction
- Increase the multi-toggle sequence window to 1.5 seconds while retaining the 600 ms OFF debounce.
- Finish the accepted OG visual pattern with explicit active color for Pinnwand and borderless nested cover/climate cards.

## Patch 0034 wall-switch state-machine correction
- Replace delayed sequence evaluation with immediate cyclic evaluation on every ON edge.
- Reset the cycle after 10 seconds, not on intermediate OFF edges.

## Patch 0035 L1 hall and guest-room migration
- Replace hall and guest-room simulations with real lighting and read-only climate telemetry.
- Gate the hall wall switch and guest-room remote logic off by default for attended cutover from production.
- Keep Tuya Local credentials UI-managed and outside Git.
## Patch 0062
Phase 3 is closed. Phase 4 floor-heating and shared-pump work is active. Only Kitchen/Living Room floor-heating previews remain.

## Patch 0081 grouped control migration
- Existing accepted wall-switch, motion and remote automations become ungated on ha-test; production duplicates must be disabled before deployment.
- Six Siterwell TRVs receive writable MQTT climate entities; five rooms use UI-managed Better Thermostat with external sensors. Bathroom DG uses native TRV control.
- Office/bedroom Overkiz covers become writable via existing UI-managed entities.
- Better Thermostat config entries are created after deployment with fixed IDs; dashboard will show unavailable climate rows until this is completed.
- Complete Raspberry Pi host/service replacement remains separate.

## Patch 0082: HMI and cutover cleanup
- Compact climate island on each heating row: status badge, minus/target/plus, no repeated actual room temperature; no taller rows.
- Legacy cutover helper layer removed. EG heating maintenance remains a real service function.
- Lotta window heating and laundry monitoring no longer depend on cutover gates. Production host replacement remains separate.

## Patch 0088 stabilization and mandatory follow-up
- Restore separate temperature chips and correct washer/dryer bell-state colors without changing runtime automations.
- REQUIRED later HMI milestone: rebuild Technik diagnostics to the approved visual structure and audit Mushroom versus native light/switch card consistency. Do not mark these as completed by Patch 0088.
