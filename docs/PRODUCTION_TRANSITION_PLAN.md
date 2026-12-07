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
