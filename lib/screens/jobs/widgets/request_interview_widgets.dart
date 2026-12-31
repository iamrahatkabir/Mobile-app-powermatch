import 'package:material_ui/material_ui.dart';

import '../../../components/pm_badge.dart';
import '../../../components/pm_pill_button.dart';
import '../../../data/mock/jobs_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';

/// New user flow, version B: parts shared by the job list, Job details and the chat.

/// Small reassurance under a Request Interview button.
class RequestNote extends StatelessWidget {
  const RequestNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Free. The company replies in chat.',
      textAlign: TextAlign.center,
      style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey500),
    );
  }
}

/// "1 of 3 interviews requested" with a bar per interview. Follows the requests live.
class RequestProgress extends StatelessWidget {
  const RequestProgress({super.key});

  static const _goal = JobsMock.requestGoal;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: JobsMock.interviewRequested,
      builder: (context, requested, _) {
        final count = requested.length;
        final done = count >= _goal;
        return Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.grey200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                done ? '$count interviews requested' : '$count of $_goal interviews requested',
                style: AppTextStyles.bodyMediumSemiBold,
              ),
              const SizedBox(height: 2),
              Text(
                done
                    ? 'Great start! You can keep requesting more.'
                    : 'More requests give you a better chance.',
                style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey500),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  for (var i = 0; i < _goal; i++) ...[
                    if (i > 0) const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 6,
                        decoration: BoxDecoration(
                          color: i < count ? AppColors.success500 : AppColors.grey200,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Chat, after a request is sent: progress and the next two best jobs, each requested
/// with one tap without leaving the chat.
class NextJobs extends StatefulWidget {
  const NextJobs({super.key, required this.requestedTitle});

  /// The job this chat is about.
  final String requestedTitle;

  @override
  State<NextJobs> createState() => _NextJobsState();
}

class _NextJobsState extends State<NextJobs> {
  /// Picked once, so a job stays in place after it's requested.
  late final _jobs = JobsMock.openNewUserMatches
      .where((job) => job.title != widget.requestedTitle)
      .take(2)
      .toList();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const RequestProgress(),
        if (_jobs.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          Text('More jobs that match you', style: AppTextStyles.bodyMediumSemiBold),
          for (final job in _jobs) ...[const SizedBox(height: 12), _NextJobCard(job: job)],
        ],
      ],
    );
  }
}

class _NextJobCard extends StatelessWidget {
  const _NextJobCard({required this.job});

  final JobMatch job;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.grey200),
      ),
      child: ValueListenableBuilder(
        valueListenable: JobsMock.interviewRequested,
        builder: (context, requested, _) {
          final done = requested.contains(job.title);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      job.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyLargeMedium,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  if (done)
                    const PmBadge(label: 'Interview Requested', tone: PmBadgeTone.grey)
                  else
                    PmBadge(label: '${job.matchPercent}% Match', tone: PmBadgeTone.success),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                '${job.city}, ${job.distanceKm} km  •  ${job.salary}',
                style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey500),
              ),
              if (!done) ...[
                const SizedBox(height: 12),
                PmPillButton(
                  label: 'Request Interview',
                  tone: PmPillTone.secondary,
                  onPressed: () => JobsMock.setInterviewRequested(job.title, true),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
