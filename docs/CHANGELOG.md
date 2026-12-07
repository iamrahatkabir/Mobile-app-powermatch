# Changelog

Format: `YYYY-MM-DD — what changed — files`

- 2026-12-07 — Project setup: CLAUDE.md + tracking docs — CLAUDE.md, docs/*
- 2026-12-07 — Installed Flutter 3.50.2 (~/development/flutter, analytics off) + Android Studio — docs/PROGRESS.md
- 2026-12-07 — Created Flutter project + shadcn_ui, theme tokens, starter Home screen — lib/main.dart, lib/theme/app_theme.dart, lib/screens/home/home_screen.dart, pubspec.yaml
- 2026-12-07 — Design catalog: category grid + category detail + registry; removed setup Home screen; muted text color fix — lib/catalog/design_registry.dart, lib/screens/catalog/*, lib/main.dart, lib/theme/app_theme.dart
- 2026-12-07 — Catalog reduced to Home + Jobs only; removed invented descriptions; hide empty descriptions — lib/catalog/design_registry.dart, lib/screens/catalog/*
- 2026-12-07 — Web prototype on Vercel (public) + desktop phone frame + deploy script — lib/components/phone_frame.dart, lib/main.dart, scripts/deploy.sh, .claude/launch.json
- 2026-12-07 — Auto-deploy: Vercel builds Flutter on push to main — vercel.json, .vercelignore, scripts/vercel-install.sh
