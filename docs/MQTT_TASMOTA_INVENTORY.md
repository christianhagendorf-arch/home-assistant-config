# Tasmota MQTT inventory

Tasmota devices: **31**

> Offline-generated. Raw captures stay outside Git. All devices remain production-owned and inventory-only.

## led-rgb-1

- Model/firmware: Arilux LC01 / 14.3.0
- MAC: `D8F15BCC5F82`
- MQTT topic: `led-rgb-1`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `tele/LWT`
- Command topics (documented, not used): `led-rgb-1/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## led-rgb-2

- Model/firmware: Arilux LC01 / 14.3.0
- MAC: `DC4F22A18B00`
- MQTT topic: `led-rgb-2`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `tele/LWT`
- Command topics (documented, not used): `led-rgb-2/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## led-rgbw-1

- Model/firmware: MagicHome RGBW / 14.3.0
- MAC: `2CF432B79659`
- MQTT topic: `led-rgbw-1`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/STATE`
- Command topics (documented, not used): `led-rgbw-1/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## led-ww-1

- Model/firmware: MagicHome / 14.3.0
- MAC: `DC4F22A2EDDA`
- MQTT topic: `led-ww-1`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/STATE`
- Command topics (documented, not used): `led-ww-1/cmnd/POWER`
- Room: office
- Function: platform light
- Migration owner: production
- ha-test status: inventory only
- Review notes: Office platform light; dimmable; office group uses 40% brightness.

## led-ww-2

- Model/firmware: MagicHome / 14.3.0
- MAC: `DC4F22A298B7`
- MQTT topic: `led-ww-2`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/STATE`
- Command topics (documented, not used): `led-ww-2/cmnd/POWER`
- Room: L1 hall
- Function: dimmable sideboard light
- Migration owner: production
- ha-test status: writable hall light
- Review notes:

## gosund-2

- Model/firmware: Gosund SP111 / 14.3.0
- MAC: `2462AB34E499`
- MQTT topic: `gosund-2`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/SENSOR; tele/STATE`
- Command topics (documented, not used): `gosund-2/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## gosund-3

- Model/firmware: Gosund SP111 / 14.3.0
- MAC: `2462AB2F4717`
- MQTT topic: `gosund-3`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/SENSOR; tele/STATE`
- Command topics (documented, not used): `gosund-3/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## gosund-4

- Model/firmware: Gosund SP111 / 14.3.0
- MAC: `2462AB2F838F`
- MQTT topic: `gosund-4`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `tele/LWT`
- Command topics (documented, not used): `gosund-4/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## gosund-6

- Model/firmware: Gosund SP111 / 14.3.0
- MAC: `2462AB202F19`
- MQTT topic: `gosund-6`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/SENSOR; tele/STATE`
- Command topics (documented, not used): `gosund-6/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## gosund-7

- Model/firmware: Gosund SP111 / 14.3.0
- MAC: `2462AB2079EB`
- MQTT topic: `gosund-7`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/SENSOR; tele/STATE`
- Command topics (documented, not used): `gosund-7/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## gosund-8

- Model/firmware: Gosund SP111 / 14.3.0
- MAC: `2462AB2F35D3`
- MQTT topic: `gosund-8`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT`
- Command topics (documented, not used): `gosund-8/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## maxcio-1

- Model/firmware: Maxcio DE-04 / 13.2.0
- MAC: `CC50E3D5AC64`
- MQTT topic: `maxcio-1`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER1; stat/POWER2; stat/RESULT; stat/STATUS; tele/LWT`
- Command topics (documented, not used): `maxcio-1/cmnd/POWER; maxcio-1/cmnd/POWER2`
- Room: kitchen
- Function: socket with integrated light ring; only the socket function is in scope
- Migration owner: production
- ha-test status: inventory only; do not model POWER2 as a light
- Review notes: The integrated light ring is intentionally unused. Preserve POWER1/POWER2 observations for diagnostics, but expose only the verified socket channel during migration.

## maxcio-2

- Model/firmware: Maxcio DE-04 / 9.1.0
- MAC: `CC50E3D5ADAA`
- MQTT topic: `maxcio-2`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `tele/LWT`
- Command topics (documented, not used): `maxcio-2/cmnd/POWER; maxcio-2/cmnd/POWER2`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## socket-swa11-1

- Model/firmware: SWA11 / 12.4.0
- MAC: `807D3A04059B`
- MQTT topic: `socket-swa11-1`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT`
- Command topics (documented, not used): `socket-swa11-1/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## socket-swa11-2

- Model/firmware: SWA11 / 14.3.0
- MAC: `807D3A03BCB6`
- MQTT topic: `socket-swa11-2`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `tele/LWT`
- Command topics (documented, not used): `socket-swa11-2/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## socket-swa11-3

- Model/firmware: SWA11 / 14.3.0
- MAC: `807D3A040841`
- MQTT topic: `socket-swa11-3`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT`
- Command topics (documented, not used): `socket-swa11-3/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## socket-swa11-4

- Model/firmware: SWA11 / 14.3.0
- MAC: `807D3A040804`
- MQTT topic: `socket-swa11-4`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `tele/LWT`
- Command topics (documented, not used): `socket-swa11-4/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## socket-swa11-5

- Model/firmware: SWA11 / 14.3.0
- MAC: `BCDDC2B1AA58`
- MQTT topic: `socket-swa11-5`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT`
- Command topics (documented, not used): `socket-swa11-5/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## socket-swa11-6

- Model/firmware: SWA11 / 14.3.0
- MAC: `BCDDC2B1730C`
- MQTT topic: `socket-swa11-6`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `tele/LWT`
- Command topics (documented, not used): `socket-swa11-6/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## socket-swa11-7

- Model/firmware: SWA11 / 14.3.0
- MAC: `BCDDC2B20901`
- MQTT topic: `socket-swa11-7`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `tele/LWT`
- Command topics (documented, not used): `socket-swa11-7/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## socket-swa11-8

- Model/firmware: SWA11 / 14.3.0
- MAC: `BCDDC2B17DA1`
- MQTT topic: `socket-swa11-8`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `tele/LWT`
- Command topics (documented, not used): `socket-swa11-8/cmnd/POWER`
- Room: second-floor hall
- Function: shoe-cabinet light
- Migration owner: ha-test after attended cutover
- ha-test status: writable migration in Patch 0039
- Review notes: Physical function confirmed as the shoe-cabinet light. Do not describe it as a generic hall or ceiling light.

## Sonoff-1

- Model/firmware: Sonoff Basic / 14.3.0
- MAC: `2462AB4C6DFC`
- MQTT topic: `sonoff-1`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/SENSOR; tele/STATE`
- Command topics (documented, not used): `sonoff-1/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## Sonoff-10

- Model/firmware: Sonoff Basic / 14.3.0
- MAC: `D8F15BC86421`
- MQTT topic: `sonoff-10`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/SENSOR; tele/STATE`
- Command topics (documented, not used): `sonoff-10/cmnd/POWER`
- Room: L1 hall
- Function: physical wall-switch input
- Migration owner: production
- ha-test status: gated physical input
- Review notes:

## Sonoff-11

- Model/firmware: Sonoff Basic / 14.3.0
- MAC: `2462AB4C6DFE`
- MQTT topic: `sonoff-11`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT`
- Command topics (documented, not used): `sonoff-11/cmnd/POWER`
- Room: living room
- Function: living room floor-heating valve
- Migration owner: production
- ha-test status: MQTT switch entity in Patch 0071; writable commands remain production-owned until cutover
- Review notes:

## Sonoff-12

- Model/firmware: Sonoff Basic / 14.3.0
- MAC: `DC4F22B0705E`
- MQTT topic: `sonoff-12`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT`
- Command topics (documented, not used): `sonoff-12/cmnd/POWER`
- Room: kitchen
- Function: kitchen floor-heating valve
- Migration owner: production
- ha-test status: MQTT switch entity in Patch 0071; writable commands remain production-owned until cutover
- Review notes:

## Sonoff-14

- Model/firmware: Sonoff Basic / 14.3.0
- MAC: `D8F15BC722F8`
- MQTT topic: `sonoff-14`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/SENSOR; tele/STATE`
- Command topics (documented, not used): `sonoff-14/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## Sonoff-15

- Model/firmware: Sonoff Basic / 14.3.0
- MAC: `DC4F229E7171`
- MQTT topic: `sonoff-15`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/SENSOR; tele/STATE`
- Command topics (documented, not used): `sonoff-15/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## Sonoff-2

- Model/firmware: Sonoff Basic / 14.3.0
- MAC: `DC4F22B074DD`
- MQTT topic: `sonoff-2`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/SENSOR; tele/STATE`
- Command topics (documented, not used): `sonoff-2/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## Sonoff-4

- Model/firmware: Sonoff Basic / 14.3.0
- MAC: `D8F15BC383EA`
- MQTT topic: `sonoff-4`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/SENSOR; tele/STATE`
- Command topics (documented, not used): `sonoff-4/cmnd/POWER`
- Room: office
- Function: pinboard light
- Migration owner: production
- ha-test status: inventory only
- Review notes: Office pinboard light. Runtime topic is lowercase `sonoff-4`; state `sonoff-4/stat/POWER`; command `sonoff-4/cmnd/POWER`.

## Sonoff-8

- Model/firmware: Sonoff Basic / 13.2.0
- MAC: `600194E163B3`
- MQTT topic: `sonoff-8`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `tele/LWT`
- Command topics (documented, not used): `sonoff-8/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:

## Sonoff-9

- Model/firmware: Sonoff Basic / 14.3.0
- MAC: `2462AB4C6A7A`
- MQTT topic: `sonoff-9`
- FullTopic: `%topic%/%prefix%/`
- Observed responses: `stat/POWER; stat/RESULT; stat/STATUS; tele/LWT; tele/SENSOR; tele/STATE`
- Command topics (documented, not used): `sonoff-9/cmnd/POWER`
- Room: unknown
- Function: unknown
- Migration owner: production
- ha-test status: inventory only
- Review notes:
