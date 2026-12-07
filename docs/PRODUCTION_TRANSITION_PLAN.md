# Production transition plan

## Objective
Reach a reversible production-cutover candidate. Every production-critical function must be real, observable, restart-safe, rollback-capable, and owned by exactly one controller.

## Current phase
**Phase 3 remains open after Patch 0058.** Patch 0058 consolidates the washing-machine and dryer HMI plus their three-state notification modes. Final closure waits for the remaining HWR, Guest Bathroom, TV-Board, and Lotta restart acceptance.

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
### Patch 0058 laundry HMI and notification modes
- Appliance status appears as German text directly below the device name: `Aus`, `Bereit`, `Läuft · <W> W`, `Endphase · <W> W`, `Fertig`, or `Nicht verfügbar`.
- A reset chip sets only the process status to `Idle` and dismisses the persistent notification; it does not switch power or change monitoring ownership.
- Each notification bell has three internal modes: `On`, `Mute once`, and `Always off`.
- Short tap cycles `On -> Mute once -> Always off -> On`. Long press opens More Info for explicit three-state selection.
- `Mute once` suppresses the current completion message and automatically returns to `On` when the next `Running` transition is detected.
- `Always off` survives subsequent program starts until manually changed.
- Monitoring cutover helpers remain independent and stay in place until the target system has been rolled out to all family devices and rollback is no longer required.

### Remaining Phase 3 acceptance before closure
- HWR: production ownership disabled, target helper enabled, immediate motion-clear auto-off accepted.
- Guest Bathroom: no early shutoff, seven-minute clear delay, motion cancellation, and ownership cutover accepted.
- TV-Board: HMI switching/color, power telemetry, five-minute auto-off, physical button, and ownership cutover accepted.
- Lotta window heating: restart confirms helper off and HVAC off.
- Patch 0058 laundry status text, reset chips, and all three bell modes accepted.

### Deferred non-blocking action list
- Add the richer appliance status icon/color design: Aus grey plug-off, Bereit grey check-circle, Läuft amber progress-clock, Endphase blue hourglass, Fertig green check, Fehler red warning.
- Replace persistent notifications with the selected mobile-app notification services.
- Enable dryer auto-off only after later power-curve and anti-crease acceptance.
- Permanently restore reliable IKEA per-device availability.
- Add the accepted Lotta Shelly Dimmer output level to a future detail/technical page.
- Keep all cutover helpers through parallel operation and remove them individually only after production migration and stable family-device rollout.
### Patch 0059 laundry interaction correction
- Short tap on either bell now cycles all three modes in order: `On -> Mute once -> Always off -> On`.
- Entering either muted mode dismisses an existing persistent completion notification.
- Reset and bell chips use the same outlined 28 px, 6 px radius visual pattern as the established `-`/`+` controls. Reset keeps the neutral icon color; the bell additionally uses amber for `On`, grey for `Mute once`, and red for `Always off`.
- Phase 3 remains open until the already listed functional acceptance gates are complete.
### Patch 0060 motion availability and window-heating controls
- HWR and Guest Bathroom MQTT motion availability now extracts `state` from the retained Zigbee2MQTT JSON payload `{"state":"online"}`.
- Lotta window-heating `-` and `+` buttons call server-side scripts that provide a numeric float to `climate.set_temperature`; dashboard templates no longer pass an untyped string.
- Temperature bounds remain 16-24 °C, step 0.5 °C, fallback/default 17 °C.
- Phase 3 remains open until HWR and Guest Bathroom motion auto-off behavior is accepted.
### Patch 0060 Lotta regular-heating presentation correction
- Lotta window heating keeps the window main icon but follows the regular-heating information hierarchy.
- Short tap toggles `off` and `heat` (shown as AUS/AUTO); long press opens More Info.
- Badge: no badge while off, clock while automatic/idle, flame while heating, warning on invalid temperature input.
- Main icon/badge colors: grey off, blue automatic/idle, amber heating, red fault.
- Secondary shows window temperature, window humidity, and AUS/AUTO/HEIZT/FEHLER.
- Target controls remain `- | target | +`, with server-side numeric scripts and 16-24 °C bounds.
