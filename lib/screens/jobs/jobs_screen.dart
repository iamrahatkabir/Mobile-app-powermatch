import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_bottom_nav_bar.dart';
import '../../components/pm_icon.dart';
import '../../data/mock/jobs_mock.dart';
import '../../prototype/prototype_states.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../walkthrough/walkthrough.dart';
import 'widgets/job_card.dart';
import 'widgets/jobs_widgets.dart';
import 'widgets/new_user_job_list.dart';

/// Jobs for You (Figma 11278:18289) — 3 states:
/// profile incomplete (11558:22334), no matches (11558:22402), matches (11444:248931).
class JobsScreen extends StatelessWidget {
  const JobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.grey50,
        bottomNavigationBar: const PmBottomNavBar(
          tabs: PmNavTab.applicantTabs,
          active: PmNavTab.jobs,
          onTap: AppRoutes.openTab,
        ),
        body: ValueListenableBuilder(
          valueListenable: currentJobsState,
          builder: (context, state, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              JobsHeader(
                profileCard: state == JobsState.profileIncomplete
                    ? const ProfileProgressCard()
                    : null,
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Padding(padding: EdgeInsets.all(AppSpacing.md), child: JobsSearchBar()),
                      switch (state) {
                        JobsState.profileIncomplete => const _ProfileIncomplete(),
                        JobsState.noMatches => const _NoMatches(),
                        JobsState.matches when newUserPush => const NewUserJobList(),
                        JobsState.matches => const _MatchList(),
                      },
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// State 1 — profile not complete: link to complete it.
class _ProfileIncomplete extends StatelessWidget {
  const _ProfileIncomplete();

  @override
  Widget build(BuildContext context) {
    return JobsEmptyState(
      message: SizedBox(
        width: 193,
        child: Text(
          'Complete your profile for faster matches.',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey500),
        ),
      ),
      action: GestureDetector(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Complete Profile',
                style: AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.blueLight600),
              ),
              const SizedBox(width: 6),
              const PmIcon(PmIcons.arrowRightBlue, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

/// State 2 — profile complete, nothing found yet.
class _NoMatches extends StatelessWidget {
  const _NoMatches();

  @override
  Widget build(BuildContext context) {
    final base = AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey500);
    return JobsEmptyState(
      message: SizedBox(
        width: 315,
        child: Text.rich(
          textAlign: TextAlign.center,
          TextSpan(
            style: base,
            children: [
              const TextSpan(text: 'Your search '),
              TextSpan(
                text: 'distance too short',
                style: base.copyWith(fontWeight: FontWeight.w600),
              ),
              const TextSpan(text: ', expand to unlock more job opportunities.'),
            ],
          ),
        ),
      ),
      action: ShadButton(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
        backgroundColor: AppColors.primary600,
        hoverBackgroundColor: AppColors.primary700,
        pressedBackgroundColor: AppColors.primary700,
        decoration: ShadDecoration(border: ShadBorder.all(radius: BorderRadius.circular(56))),
        onPressed: () {},
        child: Text('Update Profile', style: AppTextStyles.bodyMediumMedium),
      ),
    );
  }
}

/// State 3 — job match cards.
class _MatchList extends StatelessWidget {
  const _MatchList();

  @override
  Widget build(BuildContext context) {
    // Guided tutorial shows sample jobs; a new user has no interviews or offers yet.
    final jobs = Walkthrough.isActive
        ? JobsMock.tutorialMatches
        : newUserFlow
        ? JobsMock.newUserMatches
        : JobsMock.matches;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, job) in jobs.indexed) ...[
            if (i > 0) const SizedBox(height: 12),
            if (job == JobsMock.tutorialJob)
              WalkTarget(
                step: WalkStep.openJob,
                child: JobCard(job: job),
              )
            else
              JobCard(job: job),
          ],
        ],
      ),
    );
  }
}
