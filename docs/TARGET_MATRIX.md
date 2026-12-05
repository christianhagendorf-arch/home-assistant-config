# Production target matrix

## Purpose
This is the Phase-2 control document for the transition from the current production Home Assistant to the target system. It converts the remaining scope into explicit functions, ownership, gates, and handover blockers.

## Status legend
- **Accepted on target:** real entity is active on `ha-test`; remaining cutover helpers may still protect physical controls.
- **Read-only on target:** telemetry is real; production retains all write ownership.
- **Simulated:** normal HMI still uses a simulation.
- **UI setup required:** Git cannot create the integration entity; configure and verify it in the Home Assistant UI first.
- **Mapping required:** physical function or production automation evidence is incomplete.
- **Post-cutover:** intentionally does not block production handover.

## Cutover classes
- **Pre-cutover:** must be real and accepted before the handover window.
- **Cutover-window:** can be prepared earlier but must change ownership while the old controller is frozen.
- **Post-cutover:** does not block the first productive target baseline.

## Current accepted target functions

| Area | Function | Current target entity or package | Status | Cutover class | Handover blocker | Remaining gate |
|---|---|---|---|---|---:|---|
| OG Flur | Kommode, dimmable | `light.l1_hall_sideboard_light` | Accepted on target | Cutover-window | Yes | Freeze production wall-switch automation, then enable/validate target physical control |
| OG Flur | Temperature/humidity | `sensor.l1_hall_*_mqtt` | Accepted on target | Pre-cutover | Yes | Availability/restart regression only |
| OG Flur | Radiator telemetry | `sensor.l1_hall_heating_*_mqtt` | Read-only on target | Cutover-window | Yes | Writable TRV ownership belongs to heating phase |
| Arbeitszimmer | Pinnwand | `switch.office_pinboard_light` | Accepted on target | Cutover-window | Yes | Final physical wall-switch ownership |
| Arbeitszimmer | Podest, dimmable | `light.office_platform_light` | Accepted on target | Cutover-window | Yes | Final physical wall-switch ownership |
| Arbeitszimmer | Temperature/humidity | `sensor.office_*_mqtt` | Accepted on target | Pre-cutover | Yes | Availability/restart regression only |
| Arbeitszimmer | Radiator telemetry | `sensor.office_heating_*_mqtt` | Read-only on target | Cutover-window | Yes | Writable TRV ownership belongs to heating phase |
| Arbeitszimmer | Rollladen | `cover.office_shutter` | Read-only on target | Pre-cutover | Yes | Decide whether read-only is sufficient at handover; otherwise validate writable Overkiz cutover |
| Schlafzimmer | RGBW light | `light.bedroom_rgbw_light` | Accepted on target | Cutover-window | Yes | Final physical wall-switch ownership |
| Schlafzimmer | Temperature/humidity | `sensor.bedroom_*_mqtt` | Accepted on target | Pre-cutover | Yes | Availability/restart regression only |
| Schlafzimmer | Rollladen | `cover.bedroom_shutter` | Read-only on target | Pre-cutover | Yes | Decide whether read-only is sufficient at handover; otherwise validate writable Overkiz cutover |
| Gästezimmer | Tischlampe | `light.guest_room_table_lamp` | Accepted on target | Cutover-window | Yes | Freeze production remote logic, then enable/validate target remote |
| Gästezimmer | Temperature/humidity | `sensor.guest_room_*_mqtt` | Accepted on target | Pre-cutover | Yes | Availability/restart regression only |
| Gästezimmer | Radiator telemetry | `sensor.guest_room_heating_*_mqtt` | Read-only on target | Cutover-window | Yes | Writable TRV ownership belongs to heating phase |
| DG Flur | Schuhschrank | `light.l2_hall_shoe_cabinet` | Accepted on target | Pre-cutover | Yes | Confirm restart and state recovery with outlet powered |
| DG Flur | Temperature/humidity | `sensor.l2_hall_*_mqtt` | Accepted on target | Pre-cutover | Yes | Availability/restart regression only |
| Lotta | Temperature/humidity | `sensor.lotta_*_mqtt` | Accepted on target | Pre-cutover | Yes | Availability/restart regression only |
| Lotta | Radiator telemetry | `sensor.lotta_heating_*_mqtt` | Read-only on target | Cutover-window | Yes | Writable TRV ownership belongs to heating phase |
| Lotta | Window telemetry | `sensor.lotta_window_*_mqtt` from `temp_lotta_fenster3` | Accepted on target | Pre-cutover | No | Move to later detail view; remove duplicate diagnostic definitions separately |
| Lene | Temperature/humidity | `sensor.lene_*_mqtt` | Accepted on target | Pre-cutover | Yes | Availability/restart regression only |
| Lene | Radiator telemetry | `sensor.lene_heating_*_mqtt` | Read-only on target | Cutover-window | Yes | Writable TRV ownership belongs to heating phase |
| Bad DG | Temperature/TRV telemetry | `sensor.second_floor_bathroom_*_mqtt` | Read-only on target | Cutover-window | Yes | Writable TRV ownership belongs to heating phase |

## Remaining everyday functions

| Area | Function | Production evidence / candidate | Current target state | Cutover class | Handover blocker | Required evidence or next patch |
|---|---|---|---|---|---:|---|
| Hauseingang | Außenbeleuchtung | production mapping not yet reconciled | `light.entrance_outside_sim` | Pre-cutover | Yes | Physical device, entity, automation, state/command/availability, rollback |
| Hauswirtschaftsraum | Deckenlicht | production mapping not yet reconciled | `light.utility_room_ceiling_sim` | Pre-cutover | Yes | Physical device and local control mapping |
| Hauswirtschaftsraum | Waschmaschine status/notification | production automation required | simulation helpers | Pre-cutover | Yes | Export current production automation, plug/power entity, fast-restart behavior |
| Hauswirtschaftsraum | Trockner status/notification | production automation required | simulation helpers | Pre-cutover | Yes | Export current production automation, plug/power entity, fast-restart behavior |
| Gästebad EG | Licht | motion and light mappings not yet reconciled | `light.guest_bathroom_ceiling_sim` | Pre-cutover | Yes | Map light plus `motion_gaestebad`; document timeout/manual override |
| Küche | Arbeitsfläche, dimmable | production mapping required | `light.kitchen_worktop_sim` | Pre-cutover | Yes | Device, local controls, brightness/state recovery |
| Küche | Kaffee-Ecke, dimmable | production mapping required | `light.kitchen_coffee_corner_sim` | Pre-cutover | Yes | Device, local controls, brightness/state recovery |
| Küche | Essecke | IKEA light candidates exist | `light.kitchen_dining_corner_sim` | Pre-cutover | Yes | Confirm which IKEA light(s), grouping, remote/automation ownership |
| Küche | Schwibbogen | production mapping required | `light.kitchen_window_decoration_sim` | Post-cutover candidate | No | Confirm seasonal load and whether it belongs in first handover |
| Küche | Temperature/humidity | `temp_kueche` documented | simulated temperature | Pre-cutover | Yes | Add read-only target telemetry |
| Küche | Floor heating | Sonoff actuator/pump architecture documented as unresolved | `climate.kitchen_sim` | Cutover-window | Yes | Phase 4 mapping, shadow mode, attended cutover |
| Wohnzimmer | Dimmer | production mapping required | `light.living_room_demo_light_sim` | Pre-cutover | Yes | Physical device, local controls, brightness recovery |
| Wohnzimmer | Bogenlampe | production mapping required | `light.living_room_arc_lamp_sim` | Pre-cutover | Yes | Physical device and control ownership |
| Wohnzimmer | TV-Board | production mapping required | `input_boolean.living_room_tv_board_sim` | Pre-cutover | Yes | Physical switch/plug and local control mapping |
| Wohnzimmer | Temperature/humidity | `temp_wozi` documented | simulated climate header | Pre-cutover | Yes | Add read-only target telemetry |
| Wohnzimmer | Floor heating | `sonoff_minizb_2_wozi` candidate plus shared pump logic | `climate.living_room_sim` | Cutover-window | Yes | Phase 4 mapping, shadow mode, attended cutover |
| Lotta | Main light | production `light.led_rgbw_2`; physical input `sonoff_zbminir2_dg1` | `light.lotta_main_sim` | Pre-cutover | Yes | UI setup on target, exact entity ID, attended physical-control cutover |
| Lotta | Table lamp | production `light.bulb_1`; remote `osram_switch_1` | absent from normal target HMI | Pre-cutover | Yes | Tuya Local UI setup, entity ID, remote action cutover |
| Lotta | Aquarium | production actuator/safety role unresolved | `light.lotta_aquarium_sim` | Mapping required | Yes until classified | Confirm light-only versus life-support function; document fail-safe |
| Lotta | Window heating | physical actuator and safety logic unresolved | `climate.lotta_window_heating_sim` | Mapping required | Yes until classified | Identify actuator, sensor authority, limits, failure state, production automation |
| Lene | Main light | production `light.led_rgbw_3`; physical input `sonoff-9` | `light.lene_main_sim` | Pre-cutover | Yes | UI setup on target, exact entity ID, attended physical-control cutover |
| Garten | Terrassenlicht | production mapping required | `light.garden_terrace_sim` | Pre-cutover | Yes if daily use | Device/entity/local control and state recovery |
| Garten | Außenbeleuchtung | production mapping required | `light.garden_outdoor_sim` | Pre-cutover | Yes if daily use | Device/entity/local control and state recovery |
| Kinderhaus | Dachbeleuchtung | production mapping required | `light.playhouse_roof_sim` | Post-cutover candidate | No | Confirm physical device and desired first-handover scope |
| Kinderhaus | Stern | production mapping required | `light.playhouse_star_sim` | Post-cutover candidate | No | Confirm physical device and desired first-handover scope |

## Shared automations and temporary cutover controls

| Function | Current target artifact | Current rule | Removal point |
|---|---|---|---|
| Office/Bedroom physical wall switch | `input_boolean.office_bedroom_wall_switch_enabled` | Off while production owns the automation | Remove only in Phase 6 hardening after supervised target operation |
| OG hall wall switch | `input_boolean.l1_hall_wall_switch_enabled` | Off while production owns the automation | Remove only in Phase 6 hardening |
| Guest-room remote | `input_boolean.guest_room_remote_enabled` | Off while production owns the automation | Remove only in Phase 6 hardening |
| Tasmota state refresh | `migrated_tasmota_state_refresh_on_start` | Allowed non-retained state query | Reassess after all Tasmota functions and ownership are final |
| Zigbee2MQTT Discovery | disabled on `ha-test` | Must remain disabled during shared-broker migration | Reassess only as part of production identity/security cutover |

## Known inventory-only devices
Friendly names are not sufficient to promote these devices into migration scope. The unknown Gosund, SWA11, Maxcio, Sonoff, and LED-controller records remain inventory-only until a physical function and current production owner are confirmed.

## Phase-2 exit checklist
- [ ] Every simulated normal-HMI function appears in this matrix.
- [ ] Every production automation is marked migrate, replace, retire, or post-cutover.
- [ ] All UI-managed target entities have exact IDs or an explicit setup task.
- [ ] Every writable function has one cutover gate and one rollback path.
- [ ] Aquarium and window-heating safety classification is complete.
- [ ] EG heating actuators, sensors, and pump are mapped before Phase 4 implementation.
- [ ] Remaining unknown inventory devices are either mapped or explicitly excluded.
- [ ] Phase-3 patch sequence is accepted.
