import 'package:material_ui/material_ui.dart';

import 'components/pm_bottom_nav_bar.dart';
import 'screens/subscription/subscription_screen.dart';
import 'screens/tier_benefits/tier_benefits_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/splash_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/jobs/job_details_screen.dart';
import 'screens/jobs/jobs_screen.dart';
import 'screens/notifications/notifications_screen.dart';
import 'screens/offer/hired_screen.dart';
import 'screens/offer/offer_details_screen.dart';
import 'screens/offer/sign_contract_screen.dart';
import 'screens/offer/submit_info_screen.dart';
import 'screens/powershop/powershop_screen.dart';
import 'screens/walkthrough/all_set_screen.dart';

/// App navigation: Splash → Login → Home; bottom bar switches Home / Jobs.
final appNavigatorKey = GlobalKey<NavigatorState>();

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const home = '/home';
  static const jobs = '/jobs';
  static const jobDetails = '/jobs/details';
  static const notifications = '/notifications';

  // Job offer & contract flow: Offer details → Submit info → Sign contract → Hired.
  static const offerDetails = '/offer';
  static const submitInfo = '/offer/submit-info';
  static const signContract = '/offer/sign-contract';
  static const hired = '/offer/hired';

  // PowerShop: gift cards → details sheet → purchase confirmed sheet.
  static const powerShop = '/powershop';

  // Guided tutorial end screen.
  static const allSet = '/walkthrough/all-set';
  static const tierBenefits = '/tier-benefits';
  static const subscription = '/subscription';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Widget page = switch (settings.name) {
      login => LoginScreen(prefilled: settings.arguments == LoginScreen.prefilledArg),
      home => HomeScreen(openSpin: settings.arguments == HomeScreen.spinArg),
      jobs => const JobsScreen(),
      jobDetails =>
        settings.arguments is JobDetailsArgs
            ? JobDetailsScreen(args: settings.arguments! as JobDetailsArgs)
            : const JobDetailsScreen(),
      notifications => const NotificationsScreen(),
      offerDetails => const OfferDetailsScreen(),
      submitInfo => SubmitInfoScreen(
        prefilled: settings.arguments == SubmitInfoScreen.prefilledArg,
      ),
      signContract => SignContractScreen(
        stayLoading: settings.arguments == SignContractScreen.loadingArg,
      ),
      hired => const HiredScreen(),
      powerShop => PowerShopScreen(openSheet: settings.arguments as String?),
      allSet => const AllSetScreen(),
      tierBenefits => const TierBenefitsScreen(),
      subscription => const SubscriptionScreen(),
      _ => const SplashScreen(),
    };
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, _, _) => page,
      transitionsBuilder: (_, animation, _, child) =>
          FadeTransition(opacity: animation, child: child),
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
