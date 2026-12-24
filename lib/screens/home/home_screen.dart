import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_bottom_nav_bar.dart';
import '../../data/mock/home_mock.dart';
import '../../prototype/prototype_states.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../walkthrough/walkthrough.dart';
import 'home_applicant.dart';
import 'widgets/applicant_widgets.dart';
import 'widgets/home_header.dart';
import 'widgets/powershop_banner.dart';
import 'widgets/promo_banners.dart';
import 'widgets/spin_wheel_sheet.dart';
import 'widgets/tier_card.dart';
import 'widgets/week_card.dart';
import 'widgets/yellow_background.dart';

/// Home — picks the design for the selected prototype state.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.openSpin = false});

  /// Route argument: open the spin popup on arrival (guided tutorial Back).
  static const spinArg = 'home-spin';

  /// Candidate with job: open the spin popup on arrival.
  final bool openSpin;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: currentUserState,
      builder: (context, state, _) => switch (state) {
        UserState.candidateWithJob => _HomeCandidateWithJob(openSpin: openSpin),
        UserState.applicantNoJob => const HomeApplicant(),
        UserState.applicantAfterTutorial => const HomeApplicant(afterTutorial: true),
      },
    );
  }
}

/// Home — Candidate with job (Figma: "Homepage - Candidate", node 23458:26308).
class _HomeCandidateWithJob extends StatefulWidget {
  const _HomeCandidateWithJob({required this.openSpin});

  final bool openSpin;

  @override
  State<_HomeCandidateWithJob> createState() => _HomeCandidateWithJobState();
}

class _HomeCandidateWithJobState extends State<_HomeCandidateWithJob> {
  @override
  void initState() {
    super.initState();
    if (widget.openSpin) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) SpinWheelSheet.show(context);
      });
    }
  }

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
                          // Same benefits as Home — Applicant (cards do nothing here yet).
                          const UnlockSection(),
                          const SizedBox(height: 20),
                          // Spin wheel, Refer a friend, PowerShop — left-right scroll.
                          PromoBannerRow(
                            banners: [
                              WalkTarget(
                                step: WalkStep.openSpin,
                                scrollIntoView: true,
                                child: SpinBanner(onTap: () => SpinWheelSheet.show(context)),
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
