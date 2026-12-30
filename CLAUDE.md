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
- **Never add anything the user didn't ask for** (screens, categories, copy, features). Ask first.

## PowerMatch design system (source for brand, icons, assets)
- Source of truth: design system artifact https://claude.ai/artifact/P53rwd7rZwvNk1kqUknKoD
- Local copy (web design lab): `~/PowerMatch Projects/pm-design-lab-next` → tokens in `src/styles/globals.css`, rules in its `CLAUDE.md`, assets in `public/` (logo `powermatch-logo.svg`, `brand/`, `avatars/`).
- Brand: `#F8E965` (dark #E6D84E, light #FBF2A1, bg #FEFCE9, text-on-bg #7A6B0C). Text on brand = gray-900 #101828. Grays/status colors: see globals.css.
- Font: Inter via `google_fonts` (display: Poppins). Icons: **PowerMatch DS SVGs only** (`assets/icons/`, `PmIcon(PmIcons.x, size:)`). Never Lucide. New icons → export from Figma into `assets/icons/`.
- Brand rule: yellow ≤5% of a screen (primary CTA, logo, active nav, small badges, icon tiles). Match scores green.
- Screens: follow user's Figma screenshots exactly; DS only fills gaps (icons/assets/tokens).

## Prototype states
- `lib/prototype/` = prototype-only tools (States switcher). Not part of the real app; devs remove the `StateSwitcher` wrapper in `main.dart`.
- New design state: add a value to that screen's state enum in `prototype_states.dart` (e.g. `UserState`, `JobsState`), then `switch` on its notifier in the screen; new screen with states → new enum + `_StateGroup` in the switcher.
- **Landing page** (web, `lib/prototype/design_landing.dart`): opens first; all designs by category (Final version, Walkthrough, Screens, Home user, Jobs, Offer details), same look as the web Design Lab. Card → opens the design; ← in the States panel → back. List: `design_categories.dart` (new screens/states appear by themselves). Devs also remove the `DesignLanding` wrapper in `main.dart`.
- Switcher "Final version" group = tutorial v5 (default, open); "Walkthrough" group = v1–v4 (collapsed). One link runs the guided tutorial (`lib/walkthrough/`; screens wrap the button to tap in `WalkTarget(step: WalkStep.x)`; new tutorial step → add to `WalkStep`). Jumping via "Screens" stops the tutorial.
- Switcher "Screens" group jumps to screens (`ScreenJump`). Per-screen state groups: Home user (`UserState`), Jobs (`JobsState`), Offer details (`OfferState`). App flow: Splash → Login → Home; bottom bar Home ↔ Jobs; Jobs no-badge card → Job details (Request interview) → Request Interview / Undo Interview Request → badge on card; Notifications View Offer → Job details (Offer) → Offer steps 1–4 → Job details (Offer Accepted) + reward popup → PowerShop (`lib/app_routes.dart`).

## Figma
- Mobile file key `EISqWoTWjoHId1yR1AstaD`. Use figma-design-to-code skill → get_design_context. Download assets into `assets/` (never Figma URLs). Skip the iOS status bar/home indicator in designs (device draws its own).

## Tech stack
- Flutter (Dart), Material 3 base.
- UI components: **shadcn_ui** package (`pub.dev/packages/shadcn_ui`) — shadcn/ui for Flutter. Use its components first; only build custom ones when shadcn has none.
- Design tokens: `lib/theme/app_colors.dart` (Figma color + shadow names), `app_text_styles.dart` (Figma text styles), `app_theme.dart` (shadcn mapped to PM colors, AppSpacing, AppRadius). Never hard-code values in screens.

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
- Localhost: `flutter run -d web-server --web-port 3001 --release` → open http://localhost:3001 (3000 is used by the Design Lab) in normal Chrome; restart it (stop + rerun) then refresh to see edits. Debug mode can hang on Flutter's loading screen (don't use `-d chrome`: closing its window stops the app) (approximate, not exact Android).

## Stakeholder prototype (web)
- Public link: https://powermatch-prototype-mu.vercel.app (Vercel project `powermatch-prototype`).
- Tutorial version links: add `?v=1`…`?v=5` (no param = landing page with all designs), e.g. https://powermatch-prototype-mu.vercel.app/?v=4; the address bar updates when switching versions in the States panel (`lib/prototype/version_url/`)
- **Auto-deploy: push to `main` → Vercel builds Flutter itself (`vercel.json` + `scripts/vercel-install.sh`, Flutter 3.50.2 pinned) → same link updates in ~3–5 min.** Only `main` branch is used.
- If Flutter version changes locally, update `FLUTTER_VERSION` in `scripts/vercel-install.sh` too.
- Backup manual deploy: `./scripts/deploy.sh`.
- `lib/components/phone_frame.dart`: phone frame on desktop web (>600px); no effect on phones/Android.
- Local check of web build: `.claude/launch.json` → `web-build` (port 8080).

## Commands
- Run: `flutter run -d emulator-5554` (start emulator: `flutter emulators --launch Medium_Phone_API_37.0`)
- Check: `flutter analyze`
- Imports: use `package:material_ui/material_ui.dart` (not flutter/material.dart — deprecated).
