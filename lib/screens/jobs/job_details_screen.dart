import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_badge.dart';
import '../../components/pm_icon.dart';
import '../../data/mock/job_details_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import 'widgets/job_card.dart';
import 'widgets/job_details_widgets.dart';

/// Job details — applicant invited to an interview
/// (Figma: "Matches Details - No Candidate Requirements", 11447:149541).
/// Opens from a job card with the Interview badge.
class JobDetailsScreen extends StatelessWidget {
  const JobDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.grey50,
        bottomNavigationBar: const _InterviewActionBar(),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _TopBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _Hero(),
                    const DetailSectionHeader('About The Job'),
                    const _AboutJob(),
                    const DetailSectionHeader('Task That You Will Do'),
                    DetailRows(children: [
                      for (final (i, cat) in JobDetailsMock.tasks.indexed)
                        _TaskCategoryRow(category: cat, initiallyOpen: i == 0),
                    ]),
                    const DetailSectionHeader('Job Preference'),
                    _infoRows(JobDetailsMock.jobPreference),
                    const DetailSectionHeader('Candidate Requirements'),
                    _infoRows(JobDetailsMock.candidateRequirements),
                    const DetailSectionHeader('Commute Option & Distance'),
                    _infoRows(JobDetailsMock.commute),
                    const DetailSectionHeader('Benefit that you will get'),
                    _infoRows(JobDetailsMock.benefits),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _infoRows(List<DetailInfo> rows) =>
      DetailRows(children: [for (final r in rows) DetailInfoRow(info: r)]);
}

/// Yellow status area + back button + "Job Details".
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary600,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  final nav = Navigator.of(context);
                  if (nav.canPop()) {
                    nav.pop();
                  } else {
                    nav.pushReplacementNamed(AppRoutes.jobs);
                  }
                },
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(child: PmIcon(PmIcons.back, size: 20)),
                ),
              ),
              const SizedBox(width: 12),
              Text('Job Details', style: AppTextStyles.bodyLargeSemiBold),
            ],
          ),
        ),
      ),
    );
  }
}

/// Yellow curved background, job title, City/Salary card and match score.
class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 227,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SvgPicture.asset('assets/images/jobs/detail_bg_color.svg',
                      height: 198, fit: BoxFit.fill),
                ),
                Positioned(
                  top: -26,
                  child: Image.asset('assets/images/jobs/detail_illustration.png',
                      width: 325, height: 143, fit: BoxFit.cover),
                ),
                Positioned(
                  top: 16,
                  left: 16,
                  right: 16,
                  child: Column(
                    children: [
                      const OrangeIconTile(
                        icon: PmIcons.briefcaseOrange,
                        size: 52,
                        iconSize: 26,
                        radius: 16,
                      ),
                      const SizedBox(height: 12),
                      Text(JobDetailsMock.title, style: AppTextStyles.headingH5),
                      const SizedBox(height: 4),
                      const PmBadge(label: 'Interview', tone: PmBadgeTone.info),
                    ],
                  ),
                ),
                const Positioned(top: 151, left: 16, right: 16, child: _CitySalaryCard()),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 20),
            child: _MatchScore(percent: JobDetailsMock.matchPercent),
          ),
        ],
      ),
    );
  }
}

class _CitySalaryCard extends StatelessWidget {
  const _CitySalaryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11), // 16/12 minus stroke
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(AppRadius.md),
        boxShadow: AppShadows.detailCard,
      ),
      child: Row(
        children: [
          const _IconValue(icon: PmIcons.jobLocation, label: 'City', value: JobDetailsMock.city),
          const SizedBox(width: 20),
          Container(width: 1, color: AppColors.grey100),
          const SizedBox(width: 20),
          const _IconValue(icon: PmIcons.moneyTime, label: 'Salary', value: JobDetailsMock.salary),
        ],
      ),
    );
  }
}

class _IconValue extends StatelessWidget {
  const _IconValue({required this.icon, required this.label, required this.value});

  final String icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        OrangeIconTile(icon: icon),
        const SizedBox(width: 12),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey500)),
            const SizedBox(height: 2),
            Text(value, style: AppTextStyles.bodyMediumMedium),
          ],
        ),
      ],
    );
  }
}

/// "88% Match" strip in a white frame (Figma: "Score", closed).
class _MatchScore extends StatelessWidget {
  const _MatchScore({required this.percent});

  final int percent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3), // 4 minus 1px stroke
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.success50,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Figma: vector at right 19 / top -25 of the strip (SVG adds 12px bleed).
            const Positioned(
              right: 19 - 12 - 12,
              top: -25 - 8 - 12,
              child: StripesDecoration(asset: 'assets/images/jobs/stripes.svg'),
            ),
            Row(
              children: [
                const PmIcon(PmIcons.verify28, size: 28),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '$percent% Match',
                    style: AppTextStyles.bodyLargeSemiBold.copyWith(color: AppColors.black),
                  ),
                ),
                const SizedBox(width: 10),
                const PmIcon(PmIcons.arrowDownDark, size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Job description + responsibilities (Figma: "Description Job").
class _AboutJob extends StatelessWidget {
  const _AboutJob();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: CollapsibleBlock(
        title: 'Job description',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              JobDetailsMock.description,
              style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey500),
            ),
            const SizedBox(height: 20),
            Text('Responsibilities:', style: AppTextStyles.bodyMediumMedium),
            const SizedBox(height: AppSpacing.sm),
            const BulletList(items: JobDetailsMock.responsibilities),
          ],
        ),
      ),
    );
  }
}

class _TaskCategoryRow extends StatelessWidget {
  const _TaskCategoryRow({required this.category, required this.initiallyOpen});

  final TaskCategory category;
  final bool initiallyOpen;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: CollapsibleBlock(
        title: category.name,
        titleColor: AppColors.grey700,
        initiallyOpen: initiallyOpen,
        trailingBadge: category.mustHave ? const MustHaveBadge() : null,
        child: BulletList(items: category.tasks, gap: 4),
      ),
    );
  }
}

/// Fixed bottom bar: interview invite note + Confirm / Not Interested.
class _InterviewActionBar extends StatelessWidget {
  const _InterviewActionBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.grey200)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 15, 16, 12), // 16 incl. 1px top stroke
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.grey50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: AppColors.primary600,
                        shape: BoxShape.circle,
                      ),
                      child: const PmIcon(PmIcons.calendarAi, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
                          children: [
                            const TextSpan(text: 'You invited to a call interview at '),
                            TextSpan(
                              text: JobDetailsMock.interviewDate,
                              style: AppTextStyles.bodySmallSemiBold,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _PillButton(
                label: 'Confirm Interview',
                color: AppColors.primary600,
                pressedColor: AppColors.primary700,
              ),
              const SizedBox(height: AppSpacing.sm),
              _PillButton(
                label: 'Not Interested',
                color: AppColors.grey100,
                pressedColor: AppColors.grey200,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({required this.label, required this.color, required this.pressedColor});

  final String label;
  final Color color;
  final Color pressedColor;

  @override
  Widget build(BuildContext context) {
    return ShadButton(
      width: double.infinity,
      height: 48,
      backgroundColor: color,
      hoverBackgroundColor: pressedColor,
      pressedBackgroundColor: pressedColor,
      decoration: ShadDecoration(border: ShadBorder.all(radius: BorderRadius.circular(56))),
      onPressed: () {},
      child: Text(label, style: AppTextStyles.bodyMediumMedium),
    );
  }
}
