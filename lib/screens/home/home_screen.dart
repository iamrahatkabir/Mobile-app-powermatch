import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../components/pm_bottom_nav_bar.dart';
import '../../data/mock/home_mock.dart';
import '../../prototype/prototype_states.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'widgets/benefits_section.dart';
import 'widgets/home_header.dart';
import 'widgets/powershop_banner.dart';
import 'widgets/tier_card.dart';
import 'widgets/week_card.dart';

/// Home — picks the design for the selected prototype state.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: currentUserState,
      builder: (context, state, _) => switch (state) {
        UserState.candidateWithJob => const _HomeCandidateWithJob(),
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
        bottomNavigationBar: const PmBottomNavBar(active: PmNavTab.home),
        body: SingleChildScrollView(
          child: Stack(
            children: [
              const _YellowBackground(),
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
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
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
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                            child: PowershopBanner(onExplore: () {}),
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

/// Curved yellow header background + soft circle (Figma: "BG").
class _YellowBackground extends StatelessWidget {
  const _YellowBackground();

  /// Figma frame has a 44px status bar; shift so the curve sits the same
  /// distance below the header on any device.
  static const _designStatusBar = 44.0;

  @override
  Widget build(BuildContext context) {
    final shift = MediaQuery.paddingOf(context).top - _designStatusBar;
    return Transform.translate(
      offset: Offset(0, shift),
      child: _shape(),
    );
  }

  Widget _shape() {
    return SizedBox(
      width: double.infinity,
      height: 284,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned.fill(
            bottom: 12,
            child: SvgPicture.asset('assets/images/home/bg_color.svg', fit: BoxFit.fill),
          ),
          Positioned(
            top: -76,
            right: -33,
            child: SvgPicture.asset('assets/images/home/bg_ellipse.svg', width: 161, height: 161),
          ),
        ],
      ),
    );
  }
}
