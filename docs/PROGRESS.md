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
| Jobs for You — 3 states (`JobsState`): Profile incomplete / No matches / Matches | lib/screens/jobs/jobs_screen.dart | done | 11558:22334 / 11558:22402 / 11444:248931 (section 11278:18289) | parts in `lib/screens/jobs/widgets/` (header, profile card, search bar, empty state, JobCard). Mock: `lib/data/mock/jobs_mock.dart` (no-badge card Gipsarbejde at the top, as asked). Tap: Interview card → Job details (Interview); Offer card → Job details (Offer), same as Notifications View Offer; no-badge card → Job details (Request interview); requested jobs show a grey "Interview Requested" badge (`JobsMock.interviewRequested`) |
| Job details — Interview / Offer / Offer Accepted / Request interview (`JobDetailsVariant` via `JobDetailsArgs`) | lib/screens/jobs/job_details_screen.dart | done | 11447:149541 + offer section 15725:68362 | opens from Interview job cards / notification View Offer; parts in `widgets/job_details_widgets.dart`; mock `lib/data/mock/job_details_mock.dart`; Offer → View Details opens Offer step 1; Offer Accepted has Company Detail, toast, View Schedule sheet (`widgets/view_schedule_sheet.dart`, Figma 15725:67198); Request interview (not in Figma, Offer layout): single button Request Interview → grey "Interview Requested" badge + toast, button becomes "Undo Interview Request"; Confirm / Not Interested do nothing yet |
| Offer step 1 — Offer Details (state `OfferState`: can accept / already has a job) | lib/screens/offer/offer_details_screen.dart | done | 15725:65892 / 15725:66012 | Accept Offer → step 2 |
| Offer step 2 — Submit Info (blank / error / filled) | lib/screens/offer/submit_info_screen.dart | done | 15725:54593 / 15936:4322 / 15887:9631 | empty Submit shows errors; all filled → step 3 |
| Offer step 3 — Sign contract (+ loading skeleton) | lib/screens/offer/sign_contract_screen.dart | done | 15725:55634 / 15887:9714 | contract text `lib/data/mock/contract_mock.dart`; download button does nothing yet |
| Offer step 4 — Hired | lib/screens/offer/hired_screen.dart | done | 15725:56003 | Start Earning → Job details Offer Accepted + toast + reward popup; countdown static |
| Reward popup (+1000 PP) | lib/screens/jobs/widgets/reward_popup.dart | done | 24538:74889 | dialog over Job details (Offer Accepted) after Start Earning; fade + pop-in; light rays painted in code (glow + 2 blurred ray sets turning opposite ways, breathing); confetti falls once from top of screen (~2.2s) then gone; tap anywhere outside the button closes it; Go to PowerShop opens PowerShop; asset `assets/images/reward/powercoin_56.svg` |
| PowerShop — gift cards | lib/screens/powershop/powershop_screen.dart | done | v1 24539:82305 (was 24539:75948) | from reward popup Go to PowerShop; balance badge, search (visual only), category chips (select only, no filtering), featured Silvan card (`FeaturedProductCard`, not tappable), "More like this" 2-col cards (with logo or image-only) `widgets/shop_widgets.dart`; yellow header scrolls with the list; mock `lib/data/mock/powershop_mock.dart`; only F.C. København opens details (only one in Figma) |
| PowerShop — gift card sheet | lib/screens/powershop/widgets/product_sheet.dart | done | 24539:76300 / 24539:77097 / 24539:77815 | image slider (swipe, dots), cost + balance after claim (computed), scrolls to How to Redeem; Purchase → confirmed sheet; See notice static |
| PowerShop — Purchase Confirmed sheet | lib/screens/powershop/widgets/purchase_done_sheet.dart | done | 24539:77363 | Okay / X close; 'Saved to your Rewards' → My Rewards not built |
| Guided tutorial (first login) | lib/walkthrough/ (`walkthrough.dart`, `walkthrough_overlay.dart`) | done | no Figma | switcher "Walkthrough → Applicant first login" → Login → Sign In → Jobs (sample jobs, `JobsMock.tutorialMatches`) → welcome card → 13 steps: open 96% job → scroll job details to the end (no dim; scroll cue at bottom = pulsing yellow circle with bouncing double chevrons + dark pill hint; content peeks up/back every 3s until the user scrolls; tutorial only) → Request Interview (in the tutorial the button isn't sticky: it sits at the end of the details, page auto-scrolls fully to it) → "Interview requested!" card (note: real replies can take a few days, we'll notify you; 5s) → top push notification + sound (`assets/sounds/notification.wav`) → View Offer → View Details → offer steps 1–4 (info prefilled) → reward popup (pulsing ring on Go to PowerShop, no extra dim) → PowerShop F.C. København → purchase → Okay → You're all set. Spotlight (40% black dim) + hint card (hint text only; "Guided tutorial" label + "sample data" line only on the welcome card); taps blocked outside the target; not skippable. Screens mark their button with `WalkTarget`. **v2** (switcher 'Applicant first login · v2', `Walkthrough.v2`): same flow, no dark overlay, ring kept, tooltips use `AppShadows.tooltip`, tapping 3D hand (`assets/images/walkthrough/hand_tap.png`) on every tap step |
| You're all set (tutorial end) | lib/screens/walkthrough/all_set_screen.dart | placeholder | — | content/design to come from user; sparkles fall from the top on open (`ConfettiBurst`); Continue → Jobs |
| Notifications | lib/screens/notifications/notifications_screen.dart | done | 15925:20909 | opens from any bell button; mock `lib/data/mock/notifications_mock.dart`; read items 50% opacity; View Offer → Job details (Offer); other action links do nothing yet |

Navigation: `lib/app_routes.dart` (Splash → Login → Home; bottom bar taps switch Home ↔ Jobs via `AppRoutes.openTab`; Notifications → View Offer → Job details Offer → `/offer` → `/offer/submit-info` → `/offer/sign-contract` → `/offer/hired` → Job details Offer Accepted).

Design catalog: removed 2026-12-08. Shared Home parts: `widgets/yellow_background.dart`, `NotificationButton` in `widgets/home_header.dart`.

## Components
| Component | File | Notes |
|-----------|------|-------|
| PmBadge | lib/components/pm_badge.dart | tones: brand (New), success (Offer), info (Interview), error (Rejected) |
| PmPillButton | lib/components/pm_pill_button.dart | 48px pill; primary / secondary / outline; disabled = grey; `fullWidth: false` hugs label |
| Offer widgets | lib/screens/offer/widgets/offer_widgets.dart | top bar, stepper, welcome, bottom action, note, LinedRows, JobLocationRow + CommuteMap, ContactPersonRow |
| PmTextField | lib/components/pm_text_field.dart | ShadInput; icon turns dark when filled; password eye toggle |
| PmIcon / PmIcons | lib/components/pm_icon.dart | PowerMatch DS SVG icons |
| PmBottomNavBar | lib/components/pm_bottom_nav_bar.dart | `tabs:` candidateTabs (4) / applicantTabs (3); active tab uses bold icon; Home + Jobs exist |
| CroppedImage | lib/components/cropped_image.dart | reproduces Figma image crops (tier icon sprite etc.) |
| ConfettiBurst | lib/components/confetti_burst.dart | sparkles falling once from the top (~2.2s); optional `delay`; reward popup + You're all set |
| PhoneFrame | lib/components/phone_frame.dart | web desktop only, 390x844 |
| StateSwitcher (prototype only) | lib/prototype/state_switcher.dart | floating, drag by title, Hide → edge tab. Groups: Screens (jumps incl. Notifications + every Offer step) + Home user + Jobs + Offer details (step 1). Panel scrolls. Lists: `lib/prototype/prototype_states.dart` |

## Theme / tokens
`lib/theme/app_colors.dart`, `app_text_styles.dart`, `app_theme.dart` — PowerMatch tokens from Figma (Primary/Grey/Warning/Success, Inter text styles, shadows).

## Open questions / next
