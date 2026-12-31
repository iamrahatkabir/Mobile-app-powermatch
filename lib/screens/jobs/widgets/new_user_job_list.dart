import 'package:material_ui/material_ui.dart';

import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../data/mock/jobs_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import 'interview_chat_sheet.dart';
import 'job_card.dart';
import 'request_interview_widgets.dart';

/// Jobs for You, new user flow version B: the best match on top with why it fits, then
/// the other matches, all with Request Interview on the card. Requested jobs move to the
/// bottom and the next best match takes the top spot.
class NewUserJobList extends StatelessWidget {
  const NewUserJobList({super.key});

  /// Sends the request and opens the chat; back on the list, the new best match shows.
  Future<void> _request(BuildContext context, JobMatch job) async {
    JobsMock.setInterviewRequested(job.title, true);
    await InterviewChatSheet.show(context, jobTitle: job.title);
    if (!context.mounted) return;
    Scrollable.of(context).position.animateTo(
      0,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, AppSpacing.md),
      child: ValueListenableBuilder(
        valueListenable: JobsMock.interviewRequested,
        builder: (context, requested, _) {
          final open = JobsMock.openNewUserMatches;
          final sent = [
            for (final job in JobsMock.newUserMatches)
              if (requested.contains(job.title)) job,
          ];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (sent.isEmpty)
                Text(
                  '${JobsMock.newUserMatches.length} jobs match your profile',
                  style: AppTextStyles.bodyXLargeSemiBold,
                )
              else
                const RequestProgress(),
              if (open.isNotEmpty) ...[
                const _SectionTitle('Your best match'),
                JobCard(
                  job: open.first,
                  featured: true,
                  footer: _BestMatchFooter(
                    job: open.first,
                    onRequest: () => _request(context, open.first),
                  ),
                ),
              ],
              if (open.length > 1) ...[
                const _SectionTitle('More matches'),
                for (final (i, job) in open.skip(1).indexed) ...[
                  if (i > 0) const SizedBox(height: 12),
                  JobCard(
                    job: job,
                    showDistance: true,
                    footer: PmPillButton(
                      label: 'Request Interview',
                      tone: PmPillTone.secondary,
                      onPressed: () => _request(context, job),
                    ),
                  ),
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
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.lg, bottom: 12),
      child: Text(
        title,
        style: AppTextStyles.bodyMediumSemiBold.copyWith(color: AppColors.grey700),
      ),
    );
  }
}

/// Why the job fits (from the user's web profile) + Request Interview.
class _BestMatchFooter extends StatelessWidget {
  const _BestMatchFooter({required this.job, required this.onRequest});

  final JobMatch job;
  final VoidCallback onRequest;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Reason(icon: PmIcons.briefcaseTick, text: 'Matches your skills: ${job.skillNames}'),
        if (job.distanceKm != null) ...[
          const SizedBox(height: AppSpacing.sm),
          _Reason(icon: PmIcons.location, text: '${job.distanceKm} km from your home'),
        ],
        const SizedBox(height: AppSpacing.md),
        PmPillButton(label: 'Request Interview', onPressed: onRequest),
        const SizedBox(height: AppSpacing.sm),
        const RequestNote(),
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
