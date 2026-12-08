import 'package:material_ui/material_ui.dart';

import 'components/pm_bottom_nav_bar.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/splash_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/jobs/job_details_screen.dart';
import 'screens/jobs/jobs_screen.dart';

/// App navigation: Splash → Login → Home; bottom bar switches Home / Jobs.
final appNavigatorKey = GlobalKey<NavigatorState>();

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const home = '/home';
  static const jobs = '/jobs';
  static const jobDetails = '/jobs/details';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Widget page = switch (settings.name) {
      login => LoginScreen(prefilled: settings.arguments == LoginScreen.prefilledArg),
      home => const HomeScreen(),
      jobs => const JobsScreen(),
      jobDetails => const JobDetailsScreen(),
      _ => const SplashScreen(),
    };
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
    );
  }

  /// Bottom bar tap: open the tab's screen (only Home and Jobs exist yet).
  static void openTab(PmNavTab tab) {
    final route = switch (tab) {
      PmNavTab.home => home,
      PmNavTab.jobs => jobs,
      _ => null,
    };
    if (route != null) appNavigatorKey.currentState?.pushReplacementNamed(route);
  }
}
