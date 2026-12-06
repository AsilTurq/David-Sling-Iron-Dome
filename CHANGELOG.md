# Changelog

## [1.0.0] — 2026-12-06 (Initial Hybrid All-in-One Release — DCS World 2.9+ ABM & IADS)

### Added — Single-Folder Hybrid All-in-One Architecture & Legacy Mission Compatibility
- Unified **Upgraded David's Sling & Iron Dome + MLRS Target Pack** and the complete **HighDigitSAMs Ultimate Compilation (S-400, S-300PT/PS/PMU1/PMU2/V/VM/V4, SAMP/T, Pantsir-SM, SA-17 Buk M1-2, SA-2/HQ-2/SA-3, Strela-2/2M/3, Polyana-D4M1, 34Ya6E Gazetchik-E, 4 EWRs, and ERO Bunkers/Revetments/Props)** into **one single zero-conflict mod folder** (`Mods\tech\David_Sling_Iron_Dome`).
- Added built-in backward-compatibility `declare_plugin(...)` shims inside the single `entry.lua` for `Iron_Dome`, `HighDigitSAMs`, `SAM Pack`, `SAM Sites Asset Pack`, and `IDF Assets Pack`, allowing all existing DCS `.miz` missions to load cleanly with zero missing-module warnings.
- Unified `entry.lua` (`124` active load entries, `0` duplicates, `0` missing) and `Database\Sensors\sensors.lua` (`31` active sensors, `0` duplicates).
- Included authentic **`Tamir.wav` / `Tamir.sdef`** Iron Dome launch audio with clean, duplicate-free DCS 2.9+ sounders.
- Added complete bilingual (English + Turkish) visual documentation (`README.md`), promotional PDF (`docs/David_Sling_Iron_Dome_v1.0.0_Tanitim.pdf`), asset-by-asset `CREDITS.md`, and showcase graphics (`docs/images/`).

### Fixed & Upgraded — ATACMS / Ballistic Missile (ABM), C-RAM & Mid-Air Guidance Stability
- **`Stunner.lua` (David's Sling):** Fixed `Name = Stunner` nil variable bug (`Name = "Stunner"`), corrected `wsTypeOfWeapon` from `wsType_AA_Missile` to `wsType_SA_Missile`, raised ABM ceiling from `25 km` → **`60 km`** (reliably covers ATACMS `50 km` apogee & Scud-B), lowered minimum engagement range from `7.5 km` → **`1 km`**, enabled ground radar midcourse datalink + Active RF terminal homing (`Escort = 3, Head_Type = 2`, `active_radar_lock_dist = 45 km`), lowered `v_min` from `400 m/s` → **`100 m/s`** to prevent high-altitude climb self-destruction, cleaned `ModelData` stage timers (`t_inertial = 0, t_break = 0, t_end = 1e9`, `Life_Time = 240 s`, `ejection = 25 m/s`, `fuse cocking = 30`), tuned critically damped DCS 2.9+ autopilot (`K0 = 32.0, K1 = 7.2`), and set `KillDistance = 7.0 m` + `enhanced_a2a_warhead(12.0)`.
- **`Tamir.lua` (Iron Dome):** Stabilized spiral-free DCS 2.9+ flight physics (`Alfa_max = 0.65`, `K0 = 36.0, K1 = 7.8`, 2-stage motor, 60G), configured ground radar midcourse datalink + Active RF terminal homing (`Escort = 3, Head_Type = 2`) to eliminate mid-air self-destruction after steep 70° launches, lowered `v_min` (`140 → 80 m/s`), raised terminal ABM ceiling to **`20 km`**, `Life_Time = 120 s`, `4` missile channels, `0.5 s` reaction time.
- **All 4 EL/M-2084 Radars (`RT`, `SC`, `WLR`, `ELM2048_MMR`):** Raised detection & tracking ceiling from `30.5 km` → **`90 km`**, expanded elevation to **`89°`** (eliminates zenith cone-of-silence against diving ATACMS; clamped invalid `97°` & `130°` angles), lowered `reflection_limit` to **`0.001`**, fixed invalid `{1, 2}` / `{2, 1}` channel tables → **`4`**, and optimized `scan_period` (`0.5–1.0 s`).
- **`IRON_DOME_LN.EDM`:** Recalibrated RootNode `UserBox` & `BoundingBox` to fix distant/off-center F2 & Mission Editor camera framing.

### Fixed — DCS World 2.9+ Compatibility & Flexibility
- **`DAVID_SLING_LN.lua` & `IRON_DOME_LN.lua`:** Fixed `GT.visual.dirt_pos` 4-element typo, unlocked all countries/coalitions, made CP optional, enabled 4 simultaneous channels, and cross-linked both launchers to all 4 EL/M-2084 radar modes.
- **MLRS C-RAM Targets (`I9K51_GRAD`, `I9K57_URAGAN`, `I9K58_SMERCH`):** Applied DCS 2.9+ `simple_warhead(power, caliber)`, `9m55` model, `GT_t.IR_COEFFS_BODY`, and AI target detection fixes.
- **Sounders:** Removed duplicate `addLauncher(1, 11, ...)` and out-of-range launcher indices in `IRON_DOME_LN.lua` and `DAVID_SLING_Iron_Dome` scripts.
- **Verification:** Passed **`632/632`** DCS World `bin\lua.dll` compiler checks (`0` failures).
