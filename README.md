# StepUp

StepUp is an Android fitness app for the Thapar campus. It verifies step counts using motion from the phone and syncs accepted steps for leaderboards, buddy matching, and challenges.

## Where the code lives

| Path | What it contains |
| --- | --- |
| `lib/features/` | Flutter screens and view models for the dashboard, login, buddies, challenges, and leaderboards |
| `lib/data/` | Firebase repositories, step syncing, and the Flutter platform-channel bridge |
| `lib/core/` and `lib/domain/` | Navigation, shared UI, and Dart models |
| `android/app/src/main/kotlin/` | Android sensor listeners, tracking service, and platform-channel implementation |
| `android/stepup_core/` | Kotlin step verification, local ledger, replay utilities, and verification tests |
| `functions/src/` | TypeScript Firebase functions for step sync, rankings, profiles, buddies, and challenges |
| `firebase*.json`, `firestore.rules`, and `storage.rules` | Emulator configuration, Firestore indexes, and access rules |
| `test/` and `integration_test/` | Flutter unit, widget, and integration tests |
| `scripts/` | Local demo setup, sample-data seeding, and APK build helpers |

See [Firebase setup](FIREBASE_SETUP.md) for configuration, [database schema](DATABASE_SCHEMA.md) for Firestore collections, and [step engine](GENUINE_STEP_ENGINE.md) for the verification pipeline.
