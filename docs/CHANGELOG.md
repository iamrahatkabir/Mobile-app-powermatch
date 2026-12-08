# Changelog

Format: `YYYY-MM-DD — what changed — files`

- 2026-12-07 — Project setup: CLAUDE.md + tracking docs — CLAUDE.md, docs/*
- 2026-12-07 — Installed Flutter 3.50.2 (~/development/flutter, analytics off) + Android Studio — docs/PROGRESS.md
- 2026-12-07 — Created Flutter project + shadcn_ui, theme tokens, starter Home screen — lib/main.dart, lib/theme/app_theme.dart, lib/screens/home/home_screen.dart, pubspec.yaml
- 2026-12-07 — Design catalog: category grid + category detail + registry; removed setup Home screen; muted text color fix — lib/catalog/design_registry.dart, lib/screens/catalog/*, lib/main.dart, lib/theme/app_theme.dart
- 2026-12-07 — Catalog reduced to Home + Jobs only; removed invented descriptions; hide empty descriptions — lib/catalog/design_registry.dart, lib/screens/catalog/*
- 2026-12-07 — Web prototype on Vercel (public) + desktop phone frame + deploy script — lib/components/phone_frame.dart, lib/main.dart, scripts/deploy.sh, .claude/launch.json
- 2026-12-07 — Auto-deploy: Vercel builds Flutter on push to main — vercel.json, .vercelignore, scripts/vercel-install.sh
- 2026-12-07 — Localhost preview command documented — CLAUDE.md
- 2026-12-08 — Localhost now uses web-server mode (works in normal Chrome, doesn't stop) — CLAUDE.md
- 2026-12-08 — Logged design rule #9 + design system location/tokens — CLAUDE.md, docs/INSTRUCTIONS.md
- 2026-12-08 — Home screen from Figma (node 23458:26308); catalog removed; PowerMatch theme (colors, Inter, shadows); DS SVG icons replace Lucide; assets in assets/ — lib/screens/home/**, lib/components/{pm_icon,pm_bottom_nav_bar,cropped_image}.dart, lib/theme/*, lib/data/mock/home_mock.dart, lib/main.dart, pubspec.yaml, assets/**
- 2026-12-08 — Global States switcher (draggable, hideable); Home switches by state — lib/prototype/*, lib/screens/home/home_screen.dart, lib/main.dart
- 2026-12-08 — Home Applicant (no job) state from Figma 22817:25537; switcher option added; nav bar takes tab list (10px inset, spread); shared YellowBackground; phone edge tab starts mid-height — lib/screens/home/*, lib/components/pm_bottom_nav_bar.dart, lib/components/pm_icon.dart, lib/prototype/*, lib/theme/app_text_styles.dart, lib/data/mock/home_mock.dart, assets/**
- 2026-12-08 — Login flow from Figma 15893:3752: Splash (app start, 2s → Login), Login Empty/Filled, Sign In → Home; PmTextField; routes; switcher Screens group — lib/screens/auth/*, lib/components/pm_text_field.dart, lib/app_routes.dart, lib/main.dart, lib/prototype/*, lib/data/mock/login_mock.dart, lib/theme/*, lib/components/pm_icon.dart, pubspec.yaml, assets/icons/*, assets/images/brand/*
- 2026-12-08 — Jobs for You screen from Figma 11278:18289, 3 states (profile incomplete, no matches, matches) + extra card without offer/interview; PmBadge; switcher Jobs group + Jobs jump; bottom bar bold active icons + Home↔Jobs taps; outlined NotificationButton; new color/text tokens — lib/screens/jobs/**, lib/components/{pm_badge,pm_bottom_nav_bar,pm_icon}.dart, lib/data/mock/jobs_mock.dart, lib/prototype/*, lib/app_routes.dart, lib/screens/home/*, lib/theme/*, pubspec.yaml, assets/icons/*, assets/images/jobs/*
- 2026-12-08 — Job details (interview) screen from Figma 11447:149541; Interview cards open it; switcher jump; orange icons, new tokens (orange, grey25, headingH5, textXsMedium, detailCard shadow) — lib/screens/jobs/{job_details_screen.dart,widgets/job_details_widgets.dart,widgets/job_card.dart}, lib/data/mock/job_details_mock.dart, lib/app_routes.dart, lib/prototype/*, lib/theme/*, lib/components/pm_icon.dart, assets/icons/*, assets/images/jobs/*
