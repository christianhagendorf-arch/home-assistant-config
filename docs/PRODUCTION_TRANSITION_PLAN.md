# Production transition plan

## Objective
Reach a reversible production-cutover candidate. Every production-critical function must be real, observable, restart-safe, rollback-capable, and owned by exactly one controller.

## Current phase
**Phase 3 remains open after Patch 0053.** Patch 0053 corrects Kitchen Zigbee command rendering and migrates the Entrance light, but implementation alone does not close the phase. Acceptance in the actual target system is required.

## Patch 0053 scope
- Kitchen worktop and coffee-corner lights use explicit Zigbee2MQTT template-schema commands.
- Entrance outside light uses `sonoff-2`.
- No heating, pump, Aquarium, window-heating, shutter-write, Shelly-CoIoT, TV-Board, HWR, or Guest Bathroom behavior changes.

## Phase 3 completion gate
- [ ] Kitchen worktop: service, MQTT payload, physical response, state feedback, HMI, brightness, and shared wall-switch acceptance.
- [ ] Kitchen coffee corner: service, MQTT payload, physical response, state feedback, HMI, brightness, and shared wall-switch acceptance.
- [ ] Kitchen Schwibbogen: physical acceptance on `maxcio-1` socket channel only.
- [ ] Entrance outside light: physical acceptance on `sonoff-2`.
- [ ] Utility-room light and immediate motion-clear auto-off: attended cutover accepted.
- [ ] Guest-bathroom light and seven-minute motion-clear auto-off: attended cutover accepted.
- [ ] Living-room TV board: switching, power telemetry, five-minute auto-off, button, restart, and rollback accepted.
- [ ] Living-room arc lamp: Shelly connectivity, switching, power feedback, and three-level selection accepted.
- [ ] Washer and dryer real status/notification behavior replace normal-HMI simulations or are explicitly classified non-blocking.
- [ ] Lotta window heating is safely migrated or explicitly classified non-blocking with an accepted handover decision.
- [ ] Every enabled physical input has one authoritative controller and tested rollback.

## Action list
- Restore reliable per-device availability for both Kitchen IKEA lights after verifying the actual Zigbee2MQTT availability topic payload and retain behavior. Until then, their working state topics remain authoritative and the entities intentionally have no device-specific availability topic.
- Configure Gen1 Shelly CoIoT for `shelly1pm-living_room`: enable CoIoT, set unicast peer to `<HA-TEST-IP>:5683`, restart device, verify UDP 5683 reaches Home Assistant, then accept Bogenlampe switching and power feedback.
- Complete TV-Board functional acceptance.
- Export and migrate washer/dryer production logic.
- Classify Lotta window heating safety and cutover scope.
- Keep all temporary cutover helpers until Phase-6 hardening.

## Phase 4 boundary
EG floor-heating actuators and circulation-pump control remain Phase 4. Their locked HMI preview may remain during Phase 3.

## Later phases
- Phase 4: heating/pump mapping, shadow mode, attended cutover, stabilization.
- Phase 5: cutover readiness, backups, restore, runbook, go/no-go.
- Phase 6: production handover, observation, helper removal, hardening.
## Patch delivery hardening
Patch 0055 establishes the mandatory transformation-finalization routine:
- normalize every transformed YAML, Markdown, PowerShell, Python, shell, and service file to UTF-8 without BOM and LF
- remove trailing spaces and tabs
- require exactly one final LF and no blank line at EOF
- print complete `git diff --check` diagnostics
- verify the exact expected changed-file list
- delete a transformation script only after all checks pass
- never reapply a patch after a partial transformation

Future transformation scripts must call `tools/finalize_patch_transform.ps1` after writing their target files.

## Patch 0056 Phase-3 closure candidate
Patch 0056 migrates real washing-machine and dryer telemetry/state, enables washing-machine auto-off, keeps dryer auto-off gated pending a real power-curve acceptance, and migrates Lotta window heating with a safe disabled startup and 17 °C default target.

Required action list before final production handover:
- replace persistent appliance notifications with the chosen mobile-app notification services
- accept one complete washer and dryer cycle, including restart behavior
- enable dryer auto-off only after power-curve and anti-crease acceptance
- add the desired Shelly Dimmer output level to the future Lotta detail/technical page
- permanently repair IKEA per-device availability

## Patch 0057 entity cleanup
- Lotta window heating now uses `light.shellydimmer2_lotta_window_heating`.
- The obsolete Lotta window-heating simulation entities are removed.
- The Living Room arc lamp is intentionally reduced to on/off; intensity scripts, sensor, and controls are removed.
- The DG hall shoe-cabinet function and its active MQTT light entity are retired because the physical function is being removed.
- Floor-header counts are removed and washing-machine/dryer icons reflect their process state.
