import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_bottom_nav_bar.dart';
import '../../data/mock/home_mock.dart';
import '../../prototype/prototype_states.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'home_applicant.dart';
import 'widgets/benefits_section.dart';
import 'widgets/home_header.dart';
import 'widgets/powershop_banner.dart';
import 'widgets/promo_banners.dart';
import 'widgets/spin_wheel_sheet.dart';
import 'widgets/tier_card.dart';
import 'widgets/week_card.dart';
import 'widgets/yellow_background.dart';

/// Home — picks the design for the selected prototype state.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: currentUserState,
      builder: (context, state, _) => switch (state) {
        UserState.candidateWithJob => const _HomeCandidateWithJob(),
        UserState.applicantNoJob => const HomeApplicant(),
      },
    );
  }
}

/// Home — Candidate with job (Figma: "Homepage - Candidate", node 23458:26308).
class _HomeCandidateWithJob extends StatelessWidget {
  const _HomeCandidateWithJob();

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.grey50,
        bottomNavigationBar: PmBottomNavBar(
          tabs: PmNavTab.candidateTabs,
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
                      powercoins: HomeMock.powercoins,
                      hasUnread: HomeMock.hasUnreadNotifications,
                    ),
                    const Padding(
                      padding: EdgeInsets.all(AppSpacing.md),
                      child: TierCard(
                        currentTier: HomeMock.currentTier,
                        nextTier: HomeMock.nextTier,
                        hoursToNext: HomeMock.hoursToNextTier,
                        progress: HomeMock.tierProgress,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.md,
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                            ),
                            child: WeekCard(
                              week: HomeMock.weekNumber,
                              hours: HomeMock.hoursWorked,
                              earnings: HomeMock.earnings,
                              onSubmitMissingHours: () {},
                            ),
                          ),
                          const SizedBox(height: 20),
                          const BenefitsSection(
                            tierName: HomeMock.nextTier,
                            benefits: HomeMock.benefits,
                          ),
                          const SizedBox(height: 20),
                          // Spin wheel, Refer a friend, PowerShop — left-right scroll.
                          PromoBannerRow(
                            banners: [
                              SpinBanner(
                                onTap: () => SpinWheelSheet.show(context),
                              ),
                              const ReferBanner(),
                              PowershopBanner(onExplore: () {}),
                            ],
                          ),
                        ],
                      ),
                    ),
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
