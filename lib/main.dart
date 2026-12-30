import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import 'components/phone_frame.dart';
import 'prototype/design_categories.dart';
import 'prototype/design_landing.dart';
import 'prototype/version_panel.dart';
import 'prototype/version_url/version_url.dart';
import 'app_routes.dart';
import 'theme/app_theme.dart';
import 'walkthrough/walkthrough.dart';
import 'walkthrough/walkthrough_overlay.dart';

void main() {
  // Prototype only. Opens on the landing page (all designs by category); a link
  // with a version, e.g. ?v=4 (v1–v5), goes straight to that guided tutorial.
  final v = int.tryParse(Uri.base.queryParameters['v'] ?? '');
  if (v != null && v >= 1 && v <= 5) {
    currentDesign.value = v == 5 ? (finalTutorial, 0) : (earlierTutorials, v - 1);
    Walkthrough.armOnLaunch(version: v);
  } else {
    DesignLanding.visible.value = true;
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
        child: VersionPanel(
          child: PhoneFrame(child: WalkthroughOverlay(child: child!)),
        ),
      ),
    );
  }
}
