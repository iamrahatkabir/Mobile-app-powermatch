import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_bottom_nav_bar.dart';
import '../../data/mock/applicant_home_mock.dart';
import '../../data/mock/home_mock.dart';
import '../../data/mock/subscription_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'widgets/applicant_widgets.dart';
import 'widgets/finish_profile_card.dart';
import 'widgets/home_header.dart';
import 'widgets/powershop_banner.dart';
import 'widgets/promo_banners.dart';
import 'widgets/spin_locked_sheet.dart';
import 'widgets/yellow_background.dart';

/// Home — Applicant, no job (Figma "Home screen - Applicant" 24610:52765).
/// After the guided tutorial: 1000 coins + "Finish your profile" card (Figma 24858:20804).
/// Tap on the Spin banner opens the "Spin unlocks" sheet (24561:82924).
class HomeApplicant extends StatelessWidget {
  const HomeApplicant({super.key, this.afterTutorial = false});

  final bool afterTutorial;

  static void _exploreJobs() => AppRoutes.openTab(PmNavTab.jobs);

  @override
  Widget build(BuildContext context) {
    final spin = SpinBanner(
      onTap: () => SpinLockedSheet.show(
        context,
        onExploreJobs: () {
          Navigator.of(context).pop();
          _exploreJobs();
        },
      ),
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.grey50,
        bottomNavigationBar: PmBottomNavBar(
          tabs: PmNavTab.applicantTabs,
          active: PmNavTab.home,
          onTap: AppRoutes.openTab,
        ),
        body: SingleChildScrollView(
          child: Stack(
            children: [
              const YellowBackground(
                asset: 'assets/images/home/bg_color.svg',
                colorHeight: 272,
                designHeaderTop: 44,
              ),
              SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    HomeHeader(
                      name: HomeMock.userName,
                      avatar: HomeMock.avatar,
                      powercoins: afterTutorial
                          ? ApplicantHomeMock.powercoinsAfterTutorial
                          : ApplicantHomeMock.powercoins,
                      hasUnread: HomeMock.hasUnreadNotifications,
                      showCoinArrow: true,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: TierJourneyCard(
                        onSeeTiers: () => Navigator.of(context).pushNamed(AppRoutes.tierBenefits),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    if (afterTutorial) ...[
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                        child: FinishProfileCard(),
                      ),
                      const SizedBox(height: 20),
                    ],
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      child: FirstJobCard(onExploreJobs: _exploreJobs),
                    ),
                    const SizedBox(height: 20),
                    UnlockSection(
                      // Only Wolt+ has a page so far.
                      onTap: (item) {
                        if (item.title == SubscriptionMock.wolt.name) {
                          Navigator.of(context).pushNamed(AppRoutes.subscription);
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    PromoBannerRow(
                      banners: [
                        spin,
                        PowershopBanner(onExplore: () {}),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
