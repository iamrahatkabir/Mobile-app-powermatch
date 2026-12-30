import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import 'components/phone_frame.dart';
import 'prototype/design_landing.dart';
import 'prototype/state_switcher.dart';
import 'prototype/version_url/version_url.dart';
import 'app_routes.dart';
import 'theme/app_theme.dart';
import 'walkthrough/walkthrough.dart';
import 'walkthrough/walkthrough_overlay.dart';

void main() {
  // Prototype only. Web opens on the landing page (all designs by category); a link
  // with a version, e.g. ?v=4 (v1–v5), goes straight to that guided tutorial.
  final v = int.tryParse(Uri.base.queryParameters['v'] ?? '');
  final linked = v != null && v >= 1 && v <= 5;
  if (kIsWeb && !linked) {
    DesignLanding.visible.value = true;
  } else {
    Walkthrough.armOnLaunch(version: linked ? v : 5);
  }
  // The address bar shows the running version (?v=1…5).
  Walkthrough.running.addListener(() {
    final running = Walkthrough.running.value;
    if (running != null) setVersionInUrl(running);
  });
  runApp(const PowerMatchApp());
}

class PowerMatchApp extends StatelessWidget {
  const PowerMatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ShadApp(
      title: 'PowerMatch',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      themeMode: ThemeMode.light,
      navigatorKey: appNavigatorKey,
      navigatorObservers: [Walkthrough.navObserver],
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      builder: (context, child) => DesignLanding(
        child: StateSwitcher(
          child: PhoneFrame(child: WalkthroughOverlay(child: child!)),
        ),
      ),
    );
  }
}
