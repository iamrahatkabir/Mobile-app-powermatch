import 'package:material_ui/material_ui.dart';

import '../../../components/pm_badge.dart';
import '../../../components/pm_pill_button.dart';
import '../../../data/mock/jobs_mock.dart';
import '../../../prototype/prototype_states.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';

/// New user flow, version B: parts shared by the job list, Job details and the chat.

/// "4 of 5 requests left" with a bar per request, or the limit message when none are
/// left. Follows the requests live.
class RequestsLeft extends StatelessWidget {
  const RequestsLeft({super.key});

  static const _limit = JobsMock.requestLimit;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: JobsMock.interviewRequested,
      builder: (context, _, _) {
        final left = JobsMock.requestsLeft;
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
              if (left == 0)
                const RequestLimitText()
              else
                _TitleAndText(
                  title: '$left of $_limit requests left',
                  text:
                      'You get a request back when a company replies, or after '
                      '${JobsMock.requestDays} days.',
                ),
              const SizedBox(height: 12),
              Row(
                children: [
                  for (var i = 0; i < _limit; i++) ...[
                    if (i > 0) const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 6,
                        decoration: BoxDecoration(
                          color: i < left ? AppColors.success500 : AppColors.grey200,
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

/// No requests left: when the user can send a new one. On Job details it takes the place
/// of the Request Interview button.
class RequestLimitText extends StatelessWidget {
  const RequestLimitText({super.key});

  @override
  Widget build(BuildContext context) {
    return _TitleAndText(
      title: 'You’ve used your ${JobsMock.requestLimit} requests',
      text: 'You can send a new one when a company replies, or on ${JobsMock.nextRequestDay}.',
    );
  }
}

class _TitleAndText extends StatelessWidget {
  const _TitleAndText({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: AppTextStyles.bodyMediumSemiBold),
        const SizedBox(height: 2),
        Text(text, style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey500)),
      ],
    );
  }
}

/// Chat, after a request is sent: requests left and the next two best jobs, each requested
/// with one tap without leaving the chat. No jobs when no requests are left.
class NextJobs extends StatefulWidget {
  const NextJobs({super.key, required this.requestedTitle});

  /// The job this chat is about.
  final String requestedTitle;

  @override
  State<NextJobs> createState() => _NextJobsState();
}

class _NextJobsState extends State<NextJobs> {
  /// Picked once, so a job stays in place after it's requested.
  late final _jobs = JobsMock.requestsLeft == 0
      ? const <JobMatch>[]
      : JobsMock.openNewUserMatches
            .where(
              (job) =>
                  job.title != widget.requestedTitle &&
                  job.matchPercent >= JobsMock.minRequestMatch,
            )
            .take(2)
            .toList();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const RequestsLeft(),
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
                    PmBadge(label: matchLabel(job.matchPercent), tone: PmBadgeTone.success),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                '${job.city}, ${job.distanceKm} km  •  ${job.salary}',
                style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey500),
              ),
              if (!done && JobsMock.requestsLeft > 0) ...[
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
