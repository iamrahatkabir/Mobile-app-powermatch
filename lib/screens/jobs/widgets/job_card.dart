import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../app_routes.dart';
import '../../../components/pm_badge.dart';
import '../../../components/pm_icon.dart';
import '../../../data/mock/jobs_mock.dart';
import '../../../prototype/prototype_states.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import '../job_details_screen.dart';

/// Job match card (Figma: "Job Card"). Small grey labels use a 16px line box like Figma.
/// Rejected jobs show the reason instead of the match score.
class JobCard extends StatelessWidget {
  const JobCard({
    super.key,
    required this.job,
    this.featured = false,
    this.showDistance = false,
    this.footer,
  });

  final JobMatch job;

  /// Bigger title and a shadow (new user's best match).
  final bool featured;

  /// "Copenhagen, 6 km" instead of "Copenhagen".
  final bool showDistance;

  /// Extra content under the match score, e.g. a Request Interview button.
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    // Interview, Offer and no-badge jobs open Job details (Rejected not designed yet).
    // Offer → same Job details (Offer) screen as Notifications "View Offer".
    // No badge → Job details with "Request Interview".
    final opensDetails = job.status != JobStatus.rejected;
    final args = switch (job.status) {
      JobStatus.offer => const JobDetailsArgs(JobDetailsVariant.offer),
      JobStatus.none => JobDetailsArgs(
        JobDetailsVariant.requestInterview,
        jobTitle: job.title,
        // New user flow: Job details shows the tapped job.
        job: newUserFlow ? job : null,
      ),
      _ => null,
    };
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: opensDetails
          ? () => Navigator.of(context).pushNamed(AppRoutes.jobDetails, arguments: args)
          : null,
      child: _card(),
    );
  }

  Widget _card() {
    return Container(
      padding: const EdgeInsets.all(15), // Figma 16 with 1px inside stroke
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(AppRadius.md),
        boxShadow: featured ? AppShadows.dropShadow24 : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(job: job, featured: featured),
          const SizedBox(height: AppSpacing.md),
          const Divider(height: 1, thickness: 1, color: AppColors.grey200),
          const SizedBox(height: AppSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _Data(
                  label: 'City',
                  value: showDistance && job.distanceKm != null
                      ? '${job.city}, ${job.distanceKm} km'
                      : job.city,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _Data(label: 'Salary', value: job.salary),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (job.status == JobStatus.rejected)
            _RejectReason(reason: job.rejectReason ?? '')
          else
            _MatchScore(percent: job.matchPercent),
          if (footer != null) ...[const SizedBox(height: AppSpacing.md), footer!],
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.job, required this.featured});

  final JobMatch job;
  final bool featured;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: JobsMock.interviewRequested,
      builder: (context, requested, _) => _row(requested.contains(job.title)),
    );
  }

  Widget _row(bool interviewRequested) {
    final status = switch (job.status) {
      JobStatus.offer => const PmBadge(label: 'Offer', tone: PmBadgeTone.success),
      JobStatus.interview => const PmBadge(label: 'Interview', tone: PmBadgeTone.info),
      JobStatus.rejected => const PmBadge(label: 'Rejected', tone: PmBadgeTone.error),
      JobStatus.none when interviewRequested => const PmBadge(
        label: 'Interview Requested',
        tone: PmBadgeTone.grey,
      ),
      JobStatus.none => null,
    };
    // Version B of the new user flow: a requested job is no longer "New".
    final showNew = job.isNew && !(newUserPush && interviewRequested);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                job.title,
                style: featured ? AppTextStyles.headingH5 : AppTextStyles.bodyLargeMedium,
              ),
              const SizedBox(height: 2),
              Text(
                job.skills,
                style: AppTextStyles.bodySmallRegular.copyWith(
                  color: AppColors.grey500,
                  height: 16 / 12,
                ),
              ),
            ],
          ),
        ),
        if (showNew) ...[
          const SizedBox(width: 10),
          const PmBadge(label: 'New', tone: PmBadgeTone.brand),
        ],
        if (status != null) ...[SizedBox(width: showNew ? AppSpacing.sm : 10), status],
      ],
    );
  }
}

class _Data extends StatelessWidget {
  const _Data({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey500, height: 16 / 12),
        ),
        Text(value, style: AppTextStyles.bodyMediumMedium),
      ],
    );
  }
}

/// Green "89% Match" strip with the stripe decoration.
class _MatchScore extends StatelessWidget {
  const _MatchScore({required this.percent});

  final int percent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.success50,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Figma: 131×107 vector at right 19 / top -25 of the strip (SVG adds 12px bleed).
          const Positioned(
            right: 19 - 12 - 12,
            top: -25 - 12 - 12,
            child: StripesDecoration(asset: 'assets/images/jobs/stripes.svg'),
          ),
          Row(
            children: [
              const PmIcon(PmIcons.verify, size: 20),
              const SizedBox(width: 4),
              Text(
                '$percent% Match',
                style: AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.black),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Red-edged "Reason" box for rejected jobs.
class _RejectReason extends StatelessWidget {
  const _RejectReason({required this.reason});

  final String reason;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 4, 12, 4), // Figma 12 incl. 2px left stroke
        decoration: const BoxDecoration(
          color: AppColors.error25,
          border: Border(left: BorderSide(color: AppColors.error600, width: 2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Reason',
              style: AppTextStyles.bodySmallRegular.copyWith(
                color: AppColors.grey500,
                height: 16 / 12,
              ),
            ),
            Text(
              reason,
              style: AppTextStyles.bodyMediumMedium,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

/// Faint green swoosh used on match strips and the profile card.
class StripesDecoration extends StatelessWidget {
  const StripesDecoration({super.key, required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(asset, width: 154.994, height: 131.001);
}
