# Genuine-step engine — what it is and what has actually been measured

Originally based on `../StepUp_Genuine_Step_Detection_v2`, with integrated-app changes documented below. Spec: `../DOCS/StepUp_AntiFraud_Architecture_v2.md`.

## 30 November 2026: walking context across bucket boundaries

Phone diagnostics showed active foreground tracking and full motion coverage, but some handheld walking intervals failed the gait-majority check. The user confirmed normal walking with the phone in hand; no independent manual count was supplied. A four-second context halo on each side of a bucket lets the existing bounded adjacent-gait recovery see anchors across accounting boundaries. Neighbouring steps never enter the bucket's count or coverage. Each context hop retains its own bucket's Activity Recognition veto. Shake vetoes, missing-evidence checks, and credit caps remain.

On a captured interval, the old boundary-limited replay credited 0/9; the context-aware replay credits 9/9. Another short 16-count interval remains rejected in the captured replay, so this is not a complete walking-accuracy solution. These are recording-specific calibration results; historical settled records are not rewritten. Four boundary regressions were added and all 174 native tests passed. Fresh on-phone walking validation is still required.

The same phone display showed 491 raw, 9 verified, 8 pending and 33 rejected steps. The remaining 441 were SERVICE_NOT_LISTENING gap steps, not newly failed verification. Home now explains gap and unwitnessed counts, and live updates carry those fields instead of leaving them stale.

## Pipeline
1. `TYPE_STEP_COUNTER` deltas bucketed by **sensor timestamp** into 10 s buckets; the first event after (re)registration/reboot is baseline only.
2. Accelerometer (+gyro) → 25 Hz grid → 4 s windows / 2 s hops → features → explainable classifier (WALK, RUN, SHAKE, VEHICLE, STILL, UNKNOWN). Hard rules: H1 still, H2 vehicle (Activity Recognition, downgrade-only), **H3 extreme-shake veto** (dynRms ≥ 8 m/s² and churn ≥ 150 deg/s).
3. Bucket verifier: UNWITNESSED if IMU hop coverage < 0.8; REJECTED if < 50 % WALK/RUN hops; else `credited = min(raw, floor(1.15 × Σ IMU gait steps))`.
4. Ledgers: raw/display vs verified; states PENDING (not yet settled), VERIFIED, PARTIAL, REJECTED, UNWITNESSED, GAP. GAP steps (service not listening) are display-only.

## Measured on one phone (realme RMX3990, one person) — NOT a validated accuracy
Replay of all recordings with the final settings:
* Hand-held walks with ground truth (50 steps each): credited 50/52 and 54/59 counter steps (retention 1.00; one run +8 % over the manual count).
* Pocket / unlabeled walks: 45 of 65, 43 of 50, 16 of 62 counter steps credited (steps taken while handling the phone are deliberately not credited). Pooled over 5 walking recordings: 237 of 350 (68 %).
* Fast phone shaking (~7 runs): 0 of 562 counter steps credited. Sitting still: counter counted nothing.
**Not tested on hardware:** slow rhythmic shake, leg bounce, pendulum, vehicle, cycling, bag, stairs, running, other phones/people.
Treat reward use as provisional until those are tested.

## 14 November 2026: low-impact walk correction
The first fresh hotspot walk reported by the user was 50 manually counted steps; counter 56, IMU peaks 55, credited 0 (NOT_GAIT in all four buckets).
Added a bounded alternative to the heel-impact gate: independent stride alternation, cadence agreement (35% tolerance for batching), >=2 IMU peaks/hop, gyro coverage, low high-frequency fraction, limited motion/rotation, and non-pure spectrum. The original shake veto, AR downgrade, coverage and bucket-majority rules, independent IMU credit cap, and server caps remain.
Private feature replay of that same walk: 0 -> 37/56 credited (74% of reported manual 50; NOT an overall accuracy figure). Training-data result, not a fresh validation walk. Start/end buckets still undercount. Historical settled buckets and server records are NOT rewritten.
All 168 engine tests pass, including a sanitized feature fixture (timestamps shifted to zero), missing-data/adversarial checks, and synthetic shake/bounce tests with matching counter cadence. Existing private raw replays: one pocket-like recording 16 -> 32/62; other genuine recordings unchanged; recorded violent-shake sessions 0/378 and 0/84 credited. Raw recordings are local only.
Broader synthetic testing exposed a pre-existing vehicle false-WALK with matching counter cadence; the new path introduces no additional vehicle false accepts in that set. Vehicle rejection is therefore still NOT proven. Slow rhythmic shake/leg bounce on hardware and other users/phones remain untested. Do not present 100% walking or fake rejection as established.
