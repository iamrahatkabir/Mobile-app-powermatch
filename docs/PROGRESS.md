# Progress — what exists

## Status
Live prototype: https://powermatch-prototype-mu.vercel.app
Project created (`powermatch`, org `dk.powermatch`). Flutter 3.50.2, shadcn_ui 0.61.2. Emulator: `Medium_Phone_API_37.0`.
Note: Flutter 3.47+ deprecates `package:flutter/material.dart` → import `package:material_ui/material_ui.dart` instead.

## Screens
| Screen | File | Status | Figma node | Notes |
|--------|------|--------|-----------|-------|
| Home — Candidate · Has job (state `candidateWithJob`) | lib/screens/home/home_screen.dart | done | 23458:26308 | parts in `lib/screens/home/widgets/` (header, tier card, week card, benefits, PowerShop banner). Mock data: `lib/data/mock/home_mock.dart` |

| Home — Applicant · No job (state `applicantNoJob`) | lib/screens/home/home_applicant.dart | done | 22817:25537 | empty state + View Profile; 3-tab nav |
| Splash (app start) | lib/screens/auth/splash_screen.dart | done | 15893:3938 | logo, auto → Login after 2s |
| Login — Empty / Filled | lib/screens/auth/login_screen.dart | done | 15893:3919 / 15893:3900 | one screen; Filled = prefilled (`LoginMock`); Sign In → Home |
| Jobs for You — 3 states (`JobsState`): Profile incomplete / No matches / Matches | lib/screens/jobs/jobs_screen.dart | done | 11558:22334 / 11558:22402 / 11444:248931 (section 11278:18289) | parts in `lib/screens/jobs/widgets/` (header, profile card, search bar, empty state, JobCard). Mock: `lib/data/mock/jobs_mock.dart` (extra card with no offer/interview, as asked) |
| Job details — Interview | lib/screens/jobs/job_details_screen.dart | done | 11447:149541 | opens from Interview job cards; parts in `widgets/job_details_widgets.dart`; mock `lib/data/mock/job_details_mock.dart`; collapsible description/tasks; Confirm / Not Interested do nothing yet |

Navigation: `lib/app_routes.dart` (Splash → Login → Home; bottom bar taps switch Home ↔ Jobs via `AppRoutes.openTab`).

Design catalog: removed 2026-12-08. Shared Home parts: `widgets/yellow_background.dart`, `NotificationButton` in `widgets/home_header.dart`.

## Components
| Component | File | Notes |
|-----------|------|-------|
| PmBadge | lib/components/pm_badge.dart | tones: brand (New), success (Offer), info (Interview), error (Rejected) |
| PmTextField | lib/components/pm_text_field.dart | ShadInput; icon turns dark when filled; password eye toggle |
| PmIcon / PmIcons | lib/components/pm_icon.dart | PowerMatch DS SVG icons |
| PmBottomNavBar | lib/components/pm_bottom_nav_bar.dart | `tabs:` candidateTabs (4) / applicantTabs (3); active tab uses bold icon; Home + Jobs exist |
| CroppedImage | lib/components/cropped_image.dart | reproduces Figma image crops (tier icon sprite etc.) |
| PhoneFrame | lib/components/phone_frame.dart | web desktop only, 390x844 |
| StateSwitcher (prototype only) | lib/prototype/state_switcher.dart | floating, drag by title, Hide → edge tab. Groups: Screens (jump to Splash/Login/Home/Jobs) + Home user + Jobs. Lists: `lib/prototype/prototype_states.dart` |

## Theme / tokens
`lib/theme/app_colors.dart`, `app_text_styles.dart`, `app_theme.dart` — PowerMatch tokens from Figma (Primary/Grey/Warning/Success, Inter text styles, shadows).

## Open questions / next
