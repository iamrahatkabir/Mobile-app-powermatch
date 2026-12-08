import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_bottom_nav_bar.dart';
import '../../data/mock/applicant_home_mock.dart';
import '../../data/mock/home_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'widgets/applicant_widgets.dart';
import 'widgets/home_header.dart';
import 'widgets/promo_banners.dart';
import 'widgets/spin_locked_sheet.dart';
import 'widgets/yellow_background.dart';

/// Home — Applicant, no job (Figma "Home screen" 24561:82580).
/// Tap on the Spin banner opens the "Spin unlocks" sheet (24561:82924).
class HomeApplicant extends StatelessWidget {
  const HomeApplicant({super.key});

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
                    const HomeHeader(
                      name: HomeMock.userName,
                      avatar: HomeMock.avatar,
                      powercoins: ApplicantHomeMock.powercoins,
                      hasUnread: HomeMock.hasUnreadNotifications,
                      showCoinArrow: true,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: TierJourneyCard(
                        onSeeTiers: () =>
                            Navigator.of(context)
                                .pushNamed(AppRoutes.tierBenefits),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                      child: FirstJobCard(onExploreJobs: _exploreJobs),
                    ),
                    const SizedBox(height: 20),
                    const UnlockSection(),
                    const SizedBox(height: 20),
                    PromoBannerRow(banners: [const ReferBanner(), spin]),
                    const SizedBox(height: 20),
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
