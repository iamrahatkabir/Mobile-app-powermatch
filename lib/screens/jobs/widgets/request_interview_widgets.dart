import 'package:material_ui/material_ui.dart';

import '../../../components/pm_badge.dart';
import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../data/mock/jobs_mock.dart';
import '../../../prototype/prototype_states.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import 'job_details_widgets.dart';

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
      text:
          'You can send a new one when a company replies, or '
          '${newUserCalmChat ? 'in ${JobsMock.requestDays} days' : 'on ${JobsMock.nextRequestDay}'}.',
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

/// Version D: line under the Request Interview button.
class NoCvText extends StatelessWidget {
  const NoCvText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'No CV needed. You can cancel anytime.',
      textAlign: TextAlign.center,
      style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
    );
  }
}

/// Version D: what happens next. An icon and one word per step (Request → Reply →
/// Interview), and the reply time as a sentence below. After the request the first step
/// is ticked.
class RequestSteps extends StatelessWidget {
  const RequestSteps({super.key, required this.requested});

  final bool requested;

  @override
  Widget build(BuildContext context) {
    final steps = [
      (PmIcons.briefcaseOrange, requested ? 'Requested' : 'Request'),
      (PmIcons.smsOrange, 'Reply'),
      (PmIcons.calendar2, 'Interview'),
    ];
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (i, (icon, label)) in steps.indexed) ...[
              if (i > 0)
                const SizedBox(
                  height: _StepTile.size,
                  child: Center(child: PmIcon(PmIcons.arrowRight14, size: 14)),
                ),
              Expanded(
                child: Column(
                  children: [
                    _StepTile(icon: icon, done: i == 0 && requested),
                    const SizedBox(height: AppSpacing.sm),
                    Text(label, style: AppTextStyles.bodySmallSemiBold),
                  ],
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 12),
        // Not a promise: companies can take longer.
        Text(
          'Companies usually reply within ${JobsMock.requestDays} days',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
        ),
      ],
    );
  }
}

/// Orange icon tile; green with a tick when the step is done.
class _StepTile extends StatelessWidget {
  const _StepTile({required this.icon, this.done = false});

  final String icon;
  final bool done;

  static const size = 40.0;

  @override
  Widget build(BuildContext context) {
    if (!done) return OrangeIconTile(icon: icon, size: size);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.success50,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: const PmIcon(PmIcons.verify, size: 20),
    );
  }
}

/// Versions C and D, chat: what happens next, in the style of the chat's own "Interview
/// requested" line.
class ChatNextSteps extends StatelessWidget {
  const ChatNextSteps({super.key});

  @override
  Widget build(BuildContext context) {
    return _ChatSection(
      title: 'What happens next',
      // Not a promise: companies can take longer.
      text: 'Companies usually reply within ${JobsMock.requestDays} days',
      child: const RequestStepsRow(requested: true),
    );
  }
}

/// The steps on one line, small and grey: Request → Reply → Interview. After the request the
/// first step is ticked. In the chat, and in version C above Request Interview.
class RequestStepsRow extends StatelessWidget {
  const RequestStepsRow({super.key, required this.requested});

  final bool requested;

  static const _iconSize = 20.0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        if (requested)
          _step(const PmIcon(PmIcons.verify, size: _iconSize), 'Requested')
        else
          _step(_greyIcon(PmIcons.briefcaseOrange), 'Request'),
        if (requested && newUserReplyAnimation)
          const _WaitingDots()
        else
          const PmIcon(PmIcons.arrowRight14, size: 14),
        _step(_greyIcon(PmIcons.smsOrange), 'Reply'),
        const PmIcon(PmIcons.arrowRight14, size: 14),
        _step(_greyIcon(PmIcons.calendar2), 'Interview'),
      ],
    );
  }

  Widget _step(Widget icon, String label) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      icon,
      const SizedBox(width: 6),
      Text(label, style: AppTextStyles.bodySmallMedium.copyWith(color: AppColors.grey600)),
    ],
  );

  Widget _greyIcon(String icon) => ColorFiltered(
    colorFilter: const ColorFilter.mode(AppColors.grey500, BlendMode.srcIn),
    child: PmIcon(icon, size: _iconSize),
  );
}

/// Three small dots that light up one after the other, left to right: the request is on its
/// way to a reply. Still when the phone is set to reduce motion.
class _WaitingDots extends StatefulWidget {
  const _WaitingDots();

  @override
  State<_WaitingDots> createState() => _WaitingDotsState();
}

class _WaitingDotsState extends State<_WaitingDots> with SingleTickerProviderStateMixin {
  static const _count = 3;
  static const _size = 4.0;

  late final _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _anim.stop();
    } else if (!_anim.isAnimating) {
      _anim.repeat();
    }
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, _) {
        // The light starts before the first dot and ends after the last one.
        final light = _anim.value * (_count + 1) - 1;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < _count; i++) ...[
              if (i > 0) const SizedBox(width: _size),
              Container(
                width: _size,
                height: _size,
                decoration: BoxDecoration(
                  color: Color.lerp(
                    AppColors.success500,
                    AppColors.grey300,
                    (light - i).abs().clamp(0, 1).toDouble(),
                  ),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

/// ——— title ———, then [child] and a small centred text.
class _ChatSection extends StatelessWidget {
  const _ChatSection({required this.title, this.text, required this.child});

  final String title;
  final String? text;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final text = this.text;
    const line = Expanded(child: Divider(height: 1, thickness: 1, color: AppColors.grey200));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            line,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
              child: Text(
                title,
                style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
              ),
            ),
            line,
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        child,
        if (text != null) ...[
          const SizedBox(height: 12),
          Text(
            text,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey500),
          ),
        ],
      ],
    );
  }
}

/// Version C, chat: the next three best jobs, each with View Details at the right.
/// Nothing when no requests are left.
class ChatJobs extends StatelessWidget {
  const ChatJobs({super.key, required this.onOpen});

  final ValueChanged<JobMatch> onOpen;

  static const _count = 3;

  @override
  Widget build(BuildContext context) {
    final jobs = JobsMock.openNewUserMatches
        .where((job) => job.matchPercent >= JobsMock.minRequestMatch)
        .take(_count)
        .toList();
    if (JobsMock.requestsLeft == 0 || jobs.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: _ChatSection(
        title: 'More jobs that match you',
        child: Column(
          children: [
            for (final (i, job) in jobs.indexed) ...[
              if (i > 0) const SizedBox(height: AppSpacing.md),
              _ChatJobRow(job: job, onOpen: () => onOpen(job)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Job at the left, View Details at the right.
class _ChatJobRow extends StatelessWidget {
  const _ChatJobRow({required this.job, required this.onOpen});

  final JobMatch job;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                job.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodyMediumMedium,
              ),
              const SizedBox(height: 2),
              Text(
                '${job.city}, ${job.distanceKm} km  •  ${job.salary}',
                style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey500),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        PmPillButton(
          label: 'View Details',
          tone: PmPillTone.secondary,
          fullWidth: false,
          small: true,
          onPressed: onOpen,
        ),
      ],
    );
  }
}
