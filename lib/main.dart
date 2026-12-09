import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import 'components/phone_frame.dart';
import 'prototype/state_switcher.dart';
import 'prototype/version_url/version_url.dart';
import 'app_routes.dart';
import 'theme/app_theme.dart';
import 'walkthrough/walkthrough.dart';
import 'walkthrough/walkthrough_overlay.dart';

void main() {
  // Opening the prototype starts the guided tutorial: v2 by default, or the
  // version in the link, e.g. ?v=4 (v1–v4).
  final v = int.tryParse(Uri.base.queryParameters['v'] ?? '');
  Walkthrough.armOnLaunch(version: v != null && v >= 1 && v <= 4 ? v : 2);
  // Prototype only: the address bar shows the running version (?v=1…4).
  setVersionInUrl(Walkthrough.version);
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
      builder: (context, child) => StateSwitcher(
        child: PhoneFrame(child: WalkthroughOverlay(child: child!)),
      ),
    );
  }
}
