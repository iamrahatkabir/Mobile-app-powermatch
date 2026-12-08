# User Instructions Log

Rules the user gave during conversations. Follow all of them. Newest at bottom. Update/strike out if user changes a rule.

| # | Date | Instruction |
|---|------|-------------|
| 1 | 2026-12-07 | Use shadcn components (Flutter: `shadcn_ui`). Can change later. |
| 2 | 2026-12-07 | Keep answers short. |
| 3 | 2026-12-07 | Track every instruction and change in docs so new sessions don't re-read the code. |
| 4 | 2026-12-07 | Stack: Flutter, Android mobile app. |
| 5 | 2026-12-07 | ~~App opens on a Design catalog screen~~ — **replaced 2026-12-08: catalog removed, app opens on Home.** |
| 6 | 2026-12-07 | **Don't add anything beyond what the user asked** (no extra categories, screens, text, features). Ask instead. |
| 7 | 2026-12-07 | Stakeholders view the prototype via a public Vercel link (no APK). Desktop shows app in a phone frame. |
| 8 | 2026-12-07 | Only the `main` branch, no other branches. Explain things in plain, simple words (no jargon). |
| 9 | 2026-12-08 | Follow user's Figma screenshots exactly (colors, fonts, everything). Icons + other assets come from the **PowerMatch design system**. Brand color = PowerMatch design system brand color. Ask questions when unsure. |
| 10 | 2026-12-08 | **No Lucide icons.** Use PowerMatch design system icons (SVGs exported from Figma, `lib/components/pm_icon.dart`). |
| 11 | 2026-12-08 | Designs come as Figma links (file `Mobile App - PowerMatch`, key `EISqWoTWjoHId1yR1AstaD`). Build from Figma data, match exactly. |
| 12 | 2026-12-08 | Screens have multiple **states** (e.g. candidate with job / without job). Global **States switcher** (draggable, hideable, sits outside the phone on desktop) switches them. Every new state → add to that screen's enum in `lib/prototype/prototype_states.dart` (`UserState` = Home, `JobsState` = Jobs) + handle it in the screen. |
| 13 | 2026-12-08 | **Guided tutorial (walkthrough)** for applicants' first login: sample data only — said once on the welcome card; hint tooltips show only the hint (no label, step count or progress bar), **not skippable**, user can only tap what the tutorial points at. Top push notification with sound when the offer arrives. Keep it minimal & engaging. One "Walkthrough" link in the States switcher runs the whole thing. End screen "You're all set" — content to come from the user. |
| 14 | 2026-12-08 | **Guided tutorial v2**: same design as v1 but no dark overlay; tooltips get a drop shadow; a tapping hand on each tap target — v2 only; hand = designer-supplied 3D pointing-hand image (not a PM icon).  Both versions stay, each with its own link in the switcher's Walkthrough group. |
