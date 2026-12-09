import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import 'components/phone_frame.dart';
import 'prototype/state_switcher.dart';
import 'app_routes.dart';
import 'theme/app_theme.dart';
import 'walkthrough/walkthrough.dart';
import 'walkthrough/walkthrough_overlay.dart';

void main() {
  // Everyone who opens the prototype lands on the v2 guided tutorial.
  Walkthrough.armOnLaunch();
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
