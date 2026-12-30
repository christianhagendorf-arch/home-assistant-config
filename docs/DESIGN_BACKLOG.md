# Design and behavior backlog

Short working list for accepted design debt and later validation.

## Global design

- Revisit the visual weight of the floor container versus the individual room-card borders. The two-level framing is useful on mobile but may be softened after OG, DG, and Garden provide more examples.
- Re-evaluate the climate footer after Better Thermostat, floor-heating, roller-shutter, RGB-light, and second-heating-zone patterns are available.
- Revisit visual harmonization of light dimmer `-/+` controls and Mushroom Climate temperature controls. Keep the functional Mushroom Climate Card unless styling materially fails mobile acceptance criteria.
- Keep smartphone as the primary acceptance layout. Desktop must remain usable but must not force a worse mobile layout.

## Lighting

- Verify active light colors after Patch 0020; dimmable Template Cards now use `state-light-active-color` instead of hard-coded `amber`.
- Keep sliders in More Info or detail views. Main views use compact step controls for now.

## Themes

- Verify the Light/Dark switch with the user profile set to `Backend-selected`. `frontend.set_theme` cannot override a theme manually fixed in a user profile.
- Decide later whether theme selection should be global, per user, or per browser/device.

## Washer and dryer

- Validate the real automation when a new program is started immediately after `Fertig`.
- Check whether timing or state-machine improvements remove the need for a manual reset action.
- Add a manual reset control only if the automation cannot reliably resolve the state itself.

## Details and popups

- Compare More-Info Popup Card, Browser Mod, and Bubble Card when detail views are implemented.
- Candidate detail functions: dimmer slider, RGB presets, HVAC modes, cover position, Lotta window heating, office pinboard/platform.

## First-floor implementation review

- Validate the new OG room pattern on the primary smartphone HMI before popup/detail work.
- Recheck the unified 9 px icon radius across all card types.
- Reassess floor-container versus room-card border weight with EG and OG available.
- Confirm real roller-shutter capabilities and state handling before entity migration.


## Patch 0022 validation

- Verify OG hall climate footer and heating-state display.
- Verify `hvac_action` states `off`, `idle`, and `heating` consistently across EG and OG.
- Verify global dimmer behavior: off plus starts at 10 percent; icon toggle restores last brightness; 10 percent minus switches off.
- Theme-switch diagnosis remains intentionally deferred. Existing Backend-selected and global/per-user/per-browser work items remain open.


## Second-floor implementation review

- Validate DG smartphone layout for hall, Lotta, Lene, and bathroom.
- Keep RGB color selection in More Info; main cards expose toggle and 10-percent brightness steps.
- Validate Lotta window heating as a separate function before defining real control logic.
- Confirm the temperature-only DG hall row remains understandable without climate control.
- Confirm the DG bathroom remains clear with climate only and no other functions.


## Patch 0024 validation

- Verify corrected DG hall light entity.
- Validate Lotta window heating as a separate climate footer with window icon, temperature, target, and `hvac_action`.
- Validate Garden and Playhouse on the primary smartphone HMI.
- Confirm centralized package lists keep export and deployment archives synchronized.


## Patch 0025 full-house UI consolidation

- Visible theme-switch chips were removed from EG, OG, DG, and Garden because the current control is not reliable and suggests a working action.
- Keep `Night Control Light` and `Night Control Dark` available through the Home Assistant user profile.
- Before restoring a visible switch, decide global versus per-user versus per-browser/device behavior and verify `frontend.set_theme` with profile overrides.
- Recheck the two-level visual framing (floor container plus room borders) during final full-house acceptance; retain it unless mobile orientation suffers.
- Function labels are room-local and concise: use `Licht` inside personal rooms and `Dachbeleuchtung` in Kinderhaus.


## Merge classification after Patch 0025

### Accepted after merge

- visible Theme switch remains removed
- light/climate control styling may be refined later
- floor/room border weight may be refined after real entity experience
- popup/detail and RGB-preset work remains later

### Before real migration

- document room-by-room heating architecture
- document Better Thermostat candidates
- document living-room/kitchen floor-heating actuators and circulation-pump rules
- validate washer/dryer fast-restart automation before adding a reset control
- inventory MQTT topics and control ownership

## MQTT read-only baseline

- Keep `ha-test` MQTT Discovery disabled while it shares the production broker.
- Do not publish or add actuator entities during the read-only baseline.
- Inventory MQTT topics and control ownership before real entity migration.
- Define the production security migration later: external exposure, authentication, ACLs, TLS, Zigbee2MQTT, and Home Assistant clients.
- Decide whether the temporary MQTT diagnosis view is removed or developed into a permanent technical view.

## Patch 0028 infrastructure and inventory

- Verify the MQTT firewall exception persists after a real `ha-test` host reboot.
- Keep MQTT Discovery disabled and confirm no production devices return.
- Investigate and document the origin of the pre-existing `DOCKER-USER` production-host block.
- Treat the firewall exception as network reachability only, not as MQTT authorization.
- Define Mosquitto authentication, ACL, TLS, external-exposure, and cutover design during the production-migration security phase.
- Expand `docs/MQTT_INVENTORY.md` before introducing any writable MQTT entity.

## Patch 0029 MQTT inventory

- Complete and review `docs/MQTT_DEVICE_INVENTORY.md` from read-only captures.
- Resolve duplicate discovery records into physical-device ownership.
- Identify one harmless first writable pilot only after command topics, production automations, retained behavior, and rollback are documented.
- Keep raw capture files and generated CSV outside Git unless separately reviewed for sensitive content.

## Patch 0030 Tasmota inventory
- Review `docs/MQTT_TASMOTA_INVENTORY.md` together with the Zigbee2MQTT device inventory before selecting any writable pilot.
- Treat Tasmota `cmnd/` topics as writable control paths; do not publish from `ha-test` during inventory work.
- Resolve duplicate or stale Home Assistant discovery metadata before assigning migration ownership.
- Keep broker captures and Home Assistant metadata exports outside Git unless they have been explicitly reviewed and redacted.
- Preserve the production start-up status request as documentation only until the writable migration design defines ownership, retained-message behavior, and rollback.

## Patch 0031 first writable pilot decision
- Confirm the physical function behind the shortlisted Tasmota device before selecting it.
- Inventory all production automations, scripts, scenes, and start-up publications that can command the candidate.
- Define one authoritative controller during the pilot and a rollback that does not replay a retained command.
- Exclude heating, covers, security, networking, refrigeration, aquarium life support, and unattended appliances from the first writable pilot.

## Office room migration preparation
- Preserve the physical multi-toggle behavior: one ON selects office lights, two ON selections select bedroom light, three ON selections select both; a sustained OFF switches all three lights off.
- Replace the current competing automations and dynamic service call with one deterministic, English-named state machine.
- Add a short OFF debounce so intermediate OFF transitions do not cycle the lamps; tune the initial value in the 500-700 ms range during attended testing.
- Treat `switch.sonoff_4` as office pinboard light, `light.led_ww_1` as dimmable office platform light, and `light.led_rgbw_4` as bedroom light.
- Keep office heating and shutter control read-only in the initial room migration.
- Retain Overkiz cloud integration for the Connectivity Kit / TaHoma mini until official local API support for the exact gateway is confirmed.
## Office follow-up after Patch 0033
- Plan the physical wall-switch automation cutover separately; production and `ha-test` continue in parallel until the final system cutover.
- During the later automation cutover use 600 ms OFF debounce, 700 ms sequence gap, maximum count 3, 40% office platform brightness, and last-state restore for the bedroom light.
- Evaluate the final Raspberry Pi role, host rename, and replacement of the current production Pi with 32-bit OS before system cutover.
- Recheck whether the Magic Home RGBW controllers in the bedroom, Lotta, and Lene rooms can safely run current open firmware; keep Magic Home until exact hardware support is proven.
- Evaluate official local Overkiz API support for the Connectivity Kit / TaHoma mini; retain the cloud integration until then.
## Patch 0034 follow-up
- Perform the wall-switch cutover attended: disable the three production automations first, then enable `input_boolean.office_bedroom_wall_switch_enabled` on `ha-test`.
- Keep bedroom shutter control read-only until the later cover-control migration.
- Add future night, sleep, wake-up, absence, and all-off behavior only after room migrations are stable.
- Legacy simulation packages remain until their owning room patch; deployment checks duplicate package base names before restart.

## Patch 0034 final acceptance corrections
- Use a 1.5 second wall-switch sequence window; 700 ms was shorter than the observed manual toggle cadence and caused every ON edge to be evaluated as a single office selection.
- Keep the 600 ms sustained-OFF debounce.
- Use explicit template icon coloring for non-light switch entities and remove nested card borders from read-only cover and climate rows.

## Patch 0034 wall-switch state-machine correction
- Evaluate every ON edge immediately and cycle the selection count `1 -> 2 -> 3 -> 1`.
- Count 1 activates office lights, count 2 switches office lights off and activates the bedroom light, and count 3 activates both rooms.
- Preserve the selection count across intermediate OFF edges; only the 10-second reset timer returns the count to zero.
- Keep the 600 ms sustained-OFF debounce for switching all three lights off.

## Patch 0035 follow-up
- After local Tuya migrations are stable, assign fixed DHCP leases and block outbound internet access per Tuya device while preserving local access from `ha-test`; test restart and state recovery before making the block permanent.
- Never store Tuya device IDs, local keys, or account credentials in Git.
- Verify the perceived 600 ms office/bedroom OFF delay with an automation trace; do not alter the accepted selection state machine without timestamp evidence.
## Patch 0062 backlog
- Add richer Laundry status icons/colors later.
- Replace persistent completion messages with mobile-app notifications.
- Remove final floor-heating previews only after Phase 4 acceptance.

## Post-0079 production and HMI backlog
- Validate EG heating automatic restart and reconciliation with a supervised HA restart.
- Migrate remaining read-only radiator TRV setpoints and Overkiz shutters to writable control only after per-device ownership review.
- Close outstanding physical input/remote, laundry and window-heating cutover gates per function; preserve unfinished ones.
- Remove obsolete simulation packages and helpers after confirming no live consumers; do not confuse historical baselines with runtime code.
- Smartphone-first HMI pass across EG, OG, DG, Garden and Technik: consistent state colors for lights, heating, washer/dryer, errors; spacing, touch targets, typography and detail views.
- Treat complete `raspberrypi` replacement as a separate infrastructure milestone.

## Patch 0082 UI follow-up
- Check compact right-aligned climate controls on a real smartphone; maintain original row height and 28px visible chips.
- Badge indicates off, idle/wait or heating only from available HVAC action; EG floor-heating uses demand, not a fabricated climate action.
- Consider further spacing/color adjustments only after visual acceptance; simplify appliance color semantics in a later focused pass.
## Patch 0083 mobile correction
- Climate footer uses fixed-height 38px row, 44px icon column and remaining width for three 28px chips. Verify on physical smartphone.
- Temperature service values are calculated inside Home Assistant script, not in Lovelace service data.
- Technical page has concise visual status above detailed diagnostics; no cutover gates return.

## Patch 0088 mandatory HMI follow-up
- REQUIRED: Rebuild the Technik view to match the accepted visual design: compact status card, separate collapsible groups with left-aligned labels, MDI icons and right-side chevrons; preserve useful diagnostics and avoid double frames.
- REQUIRED: Audit all light and switch rows across EG/OG/DG/Garden. Select a consistent, minimal Mushroom/native card pattern, unify disabled icon grays, and eliminate unnecessary hover/ripple styling without changing device behavior.
- Verify laundry notification chips on smartphone for all exact input_select options: On (amber), Mute once (dark gray), Always off (pastel red #D98777). The 0088 template uses Mushroom amber and explicit red/gray; actual rendering remains to be accepted.
- Keep three independent 28px heating chips until a unified control is proven on the real mobile HMI. Avoid nested borders and CSS-only grouping experiments.
