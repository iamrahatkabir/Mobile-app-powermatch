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
- `lib/prototype/` = prototype-only tools (landing page + version panel). Not part of the real app; devs remove the `DesignLanding` and `VersionPanel` wrappers in `main.dart`.
- **No "states" in the UI, only versions (Version A, B, C…).** Structure: category → design → versions, all in `design_categories.dart`. New screen → add a `Design`; new version of a screen → add a `DesignVersion` (for Home/Jobs/Offer step 1: add an enum value in `prototype_states.dart` and `switch` on its notifier in the screen; it is lettered by itself).
- **Landing page** (`design_landing.dart`): opens first; designs by category (New user, Screens, Home user, Jobs, Offer details), same look as the web Design Lab. Card → opens version A. Inside, the floating version panel (`version_panel.dart`) shows ← (all designs), the name, and the versions only when there are several.
- Tutorials v1–v5 are hidden from the landing page (open only via `?v=1`…`?v=5`; v1–v4 = Versions A–D). Guided tutorial code: `lib/walkthrough/`; screens wrap the button to tap in `WalkTarget(step: WalkStep.x)`; new tutorial step → add to `WalkStep`. Opening another design stops the tutorial.
- New user flow (category "New user", `newUserVersion`), no tutorial: Version A = Login → Jobs for You → Job details → Request Interview → chat; Version B = top 3 matches (80%+) with Request Interview on the cards, every required skill by name on the cards (`newUserSkillsOnCards`), the calm chat of D, max 5 waiting requests, requested jobs stay in place with a "Requested" button and no requests left card (`newUserRequestedInPlace`), withdrawing only on Job details, a shaking Request Interview on Job details, bottom bar hides on scroll down (`newUserPush`, also true for C and D); Version C = B with View Details on the top 3 cards (`newUserViewDetails`, also true for D), without the bottom bar until the user comes back from a job (`newUserBarAfterDetails`), with the steps Request → Reply → Interview above Request Interview with moving dots between Requested and Reply while waiting (`newUserStepsAboveButton`, also true for B; dots in the chat only in C: `newUserChatReplyAnimation`), the calm chat of D plus 3 matching jobs with View Details above a tertiary "Explore more jobs" (`newUserJobsInChat`); Version D = B with View Details on the cards, the bottom bar collapsed to a round button at the right (`newUserCollapsedBar`), "3 companies near you need your skills now" as the heading of the top 3 (`newUserCompaniesNearby`), plus what happens next, monthly pay and "No CV needed" on Job details (`newUserNextSteps`); "Loading screen" (no letter, link `&v=loading-screen`, `DesignVersion.name`) = waiting screen on Jobs for You after login, when there is no match yet (`newUserLoadingScreen`, `job_matches_loading.dart`, Figma 24872:34883); "Incomplete profile" (`&v=incomplete-profile`, `newUserIncompleteProfile`) = same design, no matches until the profile is complete, primary Complete Profile button → profile checklist sheet (`profile_checklist_sheet.dart`, Figma 24963:56114; 5 steps, +50 PP each) → tap a step → reward popup → checklist with the step ticked; after all 5 steps → Loading screen; calm chat in B, C and D: no boxes, what happens next, "Explore more jobs" last, requests left in a toast at the top of the screen; a request comes back after 7 days.
- App flow: Splash → Login → Home; bottom bar Home ↔ Jobs; Jobs no-badge card → Job details (Request interview) → Request Interview / Undo Interview Request → badge on card; Notifications View Offer → Job details (Offer) → Offer steps 1–4 → Job details (Offer Accepted) + reward popup → PowerShop (`lib/app_routes.dart`).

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
- **Every design version has its own link**: `?design=<title-in-lowercase-with-dashes>&v=<letter>`, e.g. https://powermatch-prototype-mu.vercel.app/?design=show-interest-in-a-job&v=b. The address bar follows the open version; a refresh stays on it (restarts at its first screen). Code: `designQuery`/`designFromQuery` in `design_categories.dart`. Renaming a design changes its link.
- Tutorial version links: add `?v=1`…`?v=5` (no param = landing page with all designs), e.g. https://powermatch-prototype-mu.vercel.app/?v=4; the address bar updates when opening a tutorial version (`lib/prototype/version_url/`)
- **Auto-deploy: push to `main` → Vercel builds Flutter itself (`vercel.json` + `scripts/vercel-install.sh`, Flutter 3.50.2 pinned) → same link updates in ~3–5 min.** Only `main` branch is used.
- If Flutter version changes locally, update `FLUTTER_VERSION` in `scripts/vercel-install.sh` too.
- Backup manual deploy: `./scripts/deploy.sh`.
- `lib/components/phone_frame.dart`: phone frame on desktop web (>600px); no effect on phones/Android.
- Local check of web build: `.claude/launch.json` → `web-build` (port 8080).

## Commands
- Run: `flutter run -d emulator-5554` (start emulator: `flutter emulators --launch Medium_Phone_API_37.0`)
- Check: `flutter analyze`
- Imports: use `package:material_ui/material_ui.dart` (not flutter/material.dart — deprecated).
