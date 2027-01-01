import 'package:material_ui/material_ui.dart';

import '../../../app_routes.dart';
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

/// Jobs for You, new user flow version B: the top 3 matches with Request Interview, then
/// the other matches without a button. Only matches of 80% or
/// more get into the top 3. Requested jobs move to the bottom, the next best moves up.
/// At most [JobsMock.requestLimit] requests can wait at a time; then the buttons go away.
/// Version D: the heading of the top 3 says how many companies need the user.
/// Versions C and D: the top 3 cards have View Details instead; the request is on Job details.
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

  /// Version D: [count] is the number of cards below (one company each), so it is always true.
  String _bestTitle(int count) {
    if (newUserCompaniesNearby) {
      return count == 1
          ? 'A company near you needs your skills now'
          : '$count companies near you need your skills now';
    }
    return count == 1 ? 'Your best match' : 'Your best matches';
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
          // Version D shows the requests left only as a toast in the chat.
          final showRequestsLeft = sent.isNotEmpty && !newUserNextSteps;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (showRequestsLeft) const RequestsLeft(),
              if (best.isNotEmpty) ...[
                _SectionTitle(_bestTitle(best.length), first: !showRequestsLeft),
                for (final (i, job) in best.indexed) ...[
                  if (i > 0) const SizedBox(height: 12),
                  JobCard(
                    job: job,
                    featured: true,
                    showDistance: true,
                    footer: newUserViewDetails
                        ? PmPillButton(
                            label: 'View Details',
                            onPressed: () => _openDetails(context, job),
                          )
                        : JobsMock.requestsLeft > 0
                        ? PmPillButton(
                            label: 'Request Interview',
                            onPressed: () => _request(context, job),
                          )
                        : null,
                  ),
                ],
              ],
              if (more.isNotEmpty) ...[
                _SectionTitle(newUserCompaniesNearby ? 'More jobs near you' : 'More matches'),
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
        // Version D: bigger and darker, the same for every section.
        style: newUserCompaniesNearby
            ? AppTextStyles.textMdSemibold.copyWith(color: AppColors.grey900)
            : AppTextStyles.bodyMediumSemiBold.copyWith(color: AppColors.grey700),
      ),
    );
  }
}
