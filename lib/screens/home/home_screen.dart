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
  /// Guided tutorial: the user scrolls Home down to the Spin banner themselves.
  final _scroll = ScrollController();
  bool _userScrolled = false;
  bool _returningToTop = false;

  /// Back to the scroll step (v2): return to the top and start over.
  void _onWalkStep() {
    if (Walkthrough.step.value != WalkStep.scrollHome) return;
    _userScrolled = false;
    if (_scroll.hasClients && _scroll.offset > 0) {
      _returningToTop = true;
      _scroll
          .animateTo(0, duration: const Duration(milliseconds: 300), curve: Curves.easeOut)
          .whenComplete(() => _returningToTop = false);
    }
  }

  bool _onScroll(ScrollNotification n) {
    if (_returningToTop || Walkthrough.step.value != WalkStep.scrollHome) return false;
    if (n is UserScrollNotification || n.metrics.pixels > 0) _userScrolled = true;
    if (_userScrolled && n.metrics.extentAfter < 24) Walkthrough.complete(WalkStep.scrollHome);
    return false;
  }

  @override
  void dispose() {
    Walkthrough.step.removeListener(_onWalkStep);
    _scroll.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    Walkthrough.step.addListener(_onWalkStep);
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
        body: WalkTarget(
          step: WalkStep.scrollHome,
          completeOnTap: false,
          child: NotificationListener<ScrollNotification>(
            onNotification: _onScroll,
            child: SingleChildScrollView(
              controller: _scroll,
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
                              const BenefitsSection(
                                tierName: HomeMock.nextTier,
                                benefits: HomeMock.benefits,
                              ),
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
        ),
      ),
    );
  }
}
