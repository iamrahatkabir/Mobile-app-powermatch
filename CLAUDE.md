# PowerMatch Mobile App — Claude Instructions

## Session start (save tokens)
1. Read ONLY: `CLAUDE.md`, `docs/INSTRUCTIONS.md`, `docs/PROGRESS.md`, last ~10 entries of `docs/CHANGELOG.md`.
2. Do NOT scan the whole codebase. Open a code file only when the task needs it.
3. Use `docs/PROGRESS.md` (screen/component map) to find files.

## Who / what
- User is a **designer**. We design in code; front-end Flutter code is handed off to developers.
- App: **PowerMatch** mobile app. Target: **Android first** (Flutter, so iOS later is possible).

## Communication
- Answer **short**. No long explanations unless asked.

## Tech stack
- Flutter (Dart), Material 3 base.
- UI components: **shadcn_ui** package (`pub.dev/packages/shadcn_ui`) — shadcn/ui for Flutter. Use its components first; only build custom ones when shadcn has none.
- Design tokens (colors, type, spacing, radius) live in one theme file — never hard-code values in screens.

## Code rules (dev-friendly handoff)
- Structure: `lib/theme/`, `lib/components/` (reusable), `lib/screens/<feature>/`, `lib/data/mock/`.
- Mock data only (no backend) unless told otherwise.
- Small, readable widgets; clear names; no business logic in UI.

## Tracking rules (ALWAYS)
- Any new rule/preference the user gives → add it to `docs/INSTRUCTIONS.md` right away, and follow it from then on.
- Every change → one line in `docs/CHANGELOG.md` (date, what, files).
- New/changed screen or component → update `docs/PROGRESS.md`.
- If a rule in INSTRUCTIONS.md conflicts with this file, INSTRUCTIONS.md (newer) wins.

## Preview
- Live: `flutter run` on Android emulator or USB phone → hot reload with `r`, hot restart `R`.
- Quick look in browser: `flutter run -d chrome` (approximate, not exact Android).

## Commands
- Run: `flutter run -d emulator-5554` (start emulator: `flutter emulators --launch Medium_Phone_API_37.0`)
- Check: `flutter analyze`
- Imports: use `package:material_ui/material_ui.dart` (not flutter/material.dart — deprecated).
