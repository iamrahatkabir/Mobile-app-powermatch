import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import 'components/phone_frame.dart';
import 'prototype/design_categories.dart';
import 'prototype/design_landing.dart';
import 'prototype/version_panel.dart';
import 'prototype/version_url/version_url.dart';
import 'app_routes.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'walkthrough/walkthrough.dart';
import 'walkthrough/walkthrough_overlay.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Prototype only. Opens on the landing page (all designs by category). A link opens
  // its own design instead: ?design=show-interest-in-a-job&v=b, or a guided tutorial
  // with ?v=1…5.
  final query = Uri.base.queryParameters;
  final linked = designFromQuery(query);
  final tutorial = int.tryParse(query['v'] ?? '');
  if (linked != null) {
    final (design, version) = linked;
    currentDesign.value = linked;
    // Needs the app's navigator, so after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) => design.openVersion(version));
  } else if (tutorial != null && tutorial >= 1 && tutorial <= 5) {
    currentDesign.value = tutorial == 5 ? (finalTutorial, 0) : (earlierTutorials, tutorial - 1);
    Walkthrough.armOnLaunch(version: tutorial);
  } else {
    DesignLanding.visible.value = true;
  }
  // The address bar follows the open design, so a refresh stays on it.
  currentDesign.addListener(() {
    final current = currentDesign.value;
    final link = current == null ? null : designQuery(current.$1, current.$2);
    if (link != null) setQueryInUrl(link);
  });
  Walkthrough.running.addListener(() {
    final running = Walkthrough.running.value;
    if (running != null) setQueryInUrl('v=$running');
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
      // After a refresh the address still holds the last screen (#/jobs); ignore it and
      // start the design from its first screen. A linked design opens over a blank page.
      onGenerateInitialRoutes: (_) => [
        if (currentDesign.value != null && Walkthrough.running.value == null)
          PageRouteBuilder(pageBuilder: (_, _, _) => const ColoredBox(color: AppColors.white))
        else
          AppRoutes.onGenerateRoute(const RouteSettings(name: AppRoutes.splash)),
      ],
      builder: (context, child) => DesignLanding(
        child: VersionPanel(
          child: PhoneFrame(child: WalkthroughOverlay(child: child!)),
        ),
      ),
    );
  }
}
