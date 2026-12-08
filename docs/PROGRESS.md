# Progress — what exists

## Status
Live prototype: https://powermatch-prototype-mu.vercel.app
Project created (`powermatch`, org `dk.powermatch`). Flutter 3.50.2, shadcn_ui 0.61.2. Emulator: `Medium_Phone_API_37.0`.
Note: Flutter 3.47+ deprecates `package:flutter/material.dart` → import `package:material_ui/material_ui.dart` instead.

## Screens
| Screen | File | Status | Figma node | Notes |
|--------|------|--------|-----------|-------|
| Home — Candidate · Has job (app start, state `candidateWithJob`) | lib/screens/home/home_screen.dart | done | 23458:26308 | parts in `lib/screens/home/widgets/` (header, tier card, week card, benefits, PowerShop banner). Mock data: `lib/data/mock/home_mock.dart` |

| Home — Applicant · No job (state `applicantNoJob`) | lib/screens/home/home_applicant.dart | done | 22817:25537 | empty state + View Profile; 3-tab nav |

Design catalog: removed 2026-12-08. Shared Home parts: `widgets/yellow_background.dart`, `NotificationButton` in `widgets/home_header.dart`.

## Components
| Component | File | Notes |
|-----------|------|-------|
| PmIcon / PmIcons | lib/components/pm_icon.dart | PowerMatch DS SVG icons |
| PmBottomNavBar | lib/components/pm_bottom_nav_bar.dart | `tabs:` candidateTabs (4) / applicantTabs (3); only Home exists yet |
| CroppedImage | lib/components/cropped_image.dart | reproduces Figma image crops (tier icon sprite etc.) |
| PhoneFrame | lib/components/phone_frame.dart | web desktop only, 390x844 |
| StateSwitcher (prototype only) | lib/prototype/state_switcher.dart | floating, drag by title, Hide → edge tab. States list: `lib/prototype/prototype_states.dart` |

## Theme / tokens
`lib/theme/app_colors.dart`, `app_text_styles.dart`, `app_theme.dart` — PowerMatch tokens from Figma (Primary/Grey/Warning/Success, Inter text styles, shadows).

## Open questions / next
