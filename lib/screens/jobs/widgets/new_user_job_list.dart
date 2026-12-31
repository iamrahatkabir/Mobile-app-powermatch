import 'package:material_ui/material_ui.dart';

import '../../../app_routes.dart';
import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../data/mock/jobs_mock.dart';
import '../../../prototype/prototype_states.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import '../job_details_screen.dart';
import 'interview_chat_sheet.dart';
import 'job_card.dart';
import 'request_interview_widgets.dart';

/// Jobs for You, new user flow version B: the top 3 matches with how many skills match,
/// and Request Interview, then the other matches without a button. Only matches of 80% or
/// more get into the top 3. Requested jobs move to the bottom, the next best moves up.
/// At most [JobsMock.requestLimit] requests can wait at a time; then the buttons go away.
/// Versions C, D and E: the top 3 cards have View Details instead; the request is on Job details.
class NewUserJobList extends StatelessWidget {
  const NewUserJobList({super.key});

  static const _bestCount = 3;

  /// Sends the request and opens the chat; back on the list, the new best match shows.
  Future<void> _request(BuildContext context, JobMatch job) async {
    JobsMock.setInterviewRequested(job.title, true);
    await InterviewChatSheet.show(context, jobTitle: job.title);
    if (!context.mounted) return;
    Scrollable.of(context).position
        .animateTo(0, duration: const Duration(milliseconds: 400), curve: Curves.easeOut);
  }

  void _openDetails(BuildContext context, JobMatch job) => Navigator.of(context).pushNamed(
    AppRoutes.jobDetails,
    arguments: JobDetailsArgs(JobDetailsVariant.requestInterview, jobTitle: job.title, job: job),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, AppSpacing.md),
      child: ValueListenableBuilder(
        valueListenable: JobsMock.interviewRequested,
        builder: (context, requested, _) {
          final open = JobsMock.openNewUserMatches;
          final best = open
              .where((job) => job.matchPercent >= JobsMock.minRequestMatch)
              .take(_bestCount)
              .toList();
          final more = open.skip(best.length).toList();
          final sent = [
            for (final job in JobsMock.newUserPushMatches)
              if (requested.contains(job.title)) job,
          ];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (sent.isNotEmpty) const RequestsLeft(),
              if (best.isNotEmpty) ...[
                _SectionTitle(
                  best.length == 1 ? 'Your best match' : 'Your best matches',
                  first: sent.isEmpty,
                ),
                for (final (i, job) in best.indexed) ...[
                  if (i > 0) const SizedBox(height: 12),
                  JobCard(
                    job: job,
                    featured: true,
                    showDistance: true,
                    footer: _BestMatchFooter(
                      job: job,
                      buttonLabel: newUserPushDetails ? 'View Details' : 'Request Interview',
                      onPressed: newUserPushDetails
                          ? () => _openDetails(context, job)
                          : JobsMock.requestsLeft > 0
                          ? () => _request(context, job)
                          : null,
                    ),
                  ),
                ],
              ],
              if (more.isNotEmpty) ...[
                const _SectionTitle('More matches'),
                for (final (i, job) in more.indexed) ...[
                  if (i > 0) const SizedBox(height: 12),
                  JobCard(job: job, showDistance: true),
                ],
              ],
              if (sent.isNotEmpty) ...[
                const _SectionTitle('Requested'),
                for (final (i, job) in sent.indexed) ...[
                  if (i > 0) const SizedBox(height: 12),
                  JobCard(job: job, showDistance: true),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.first = false});

  final String title;

  /// First on the page: no space above.
  final bool first;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: first ? 0 : AppSpacing.lg, bottom: 12),
      child: Text(
        title,
        style: AppTextStyles.bodyMediumSemiBold.copyWith(color: AppColors.grey700),
      ),
    );
  }
}

/// How many of the user's skills (from the web profile) match (version B only) + the card's button.
class _BestMatchFooter extends StatelessWidget {
  const _BestMatchFooter({required this.job, required this.buttonLabel, required this.onPressed});

  final JobMatch job;
  final String buttonLabel;

  /// Null when no requests are left (version B): no button.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!newUserPushDetails) ...[
          _Reason(
            icon: PmIcons.briefcaseTick,
            text: job.skillCount == 1
                ? '1 of your skills matches'
                : '${job.skillCount} of your skills match',
          ),
          if (onPressed != null) const SizedBox(height: AppSpacing.md),
        ],
        if (onPressed != null) PmPillButton(label: buttonLabel, onPressed: onPressed!),
      ],
    );
  }
}

class _Reason extends StatelessWidget {
  const _Reason({required this.icon, required this.text});

  final String icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PmIcon(icon, size: 20),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey700),
          ),
        ),
      ],
    );
  }
}
