# Progress — what exists

## Status
Live prototype: https://powermatch-prototype-mu.vercel.app
Project created (`powermatch`, org `dk.powermatch`). Flutter 3.50.2, shadcn_ui 0.61.2. Emulator: `Medium_Phone_API_37.0`.
Note: Flutter 3.47+ deprecates `package:flutter/material.dart` → import `package:material_ui/material_ui.dart` instead.

## Screens
| Screen | File | Status | Notes |
|--------|------|--------|-------|
| Design catalog (app start) | lib/screens/catalog/catalog_screen.dart | done | 2-col grid of categories |
| Category detail | lib/screens/catalog/category_screen.dart | done | lists designs in a category, empty state |

Registry: `lib/catalog/design_registry.dart` — categories: Home, Jobs (both empty, no descriptions). Register every new screen here (DesignEntry, status draft/ready).

## Components
| Component | File | Based on (shadcn) | Notes |
|-----------|------|-------------------|-------|
| PhoneFrame | lib/components/phone_frame.dart | — (custom) | web desktop only, 390x844 |

## Theme / tokens
File: `lib/theme/app_theme.dart` — AppTheme (shadcn Slate placeholder), AppSpacing (4pt grid). Muted text color fixed via textTheme (shadcn default muted has no color).

## Open questions / next
- Get brand colors, fonts, logo (Figma?).
