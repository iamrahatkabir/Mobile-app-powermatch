import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_badge.dart';
import '../../components/pm_icon.dart';
import '../../components/pm_pill_button.dart';
import '../../data/mock/job_details_mock.dart';
import '../../data/mock/jobs_mock.dart';
import '../../data/mock/offer_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../../walkthrough/walkthrough.dart';
import '../offer/widgets/offer_widgets.dart';
import 'widgets/job_card.dart';
import 'widgets/job_details_widgets.dart';
import 'widgets/interview_invite_sheet.dart';
import 'widgets/reward_popup.dart';
import 'widgets/view_schedule_sheet.dart';

/// Which job details design to show.
enum JobDetailsVariant {
  /// Figma 11447:149541 — "Interview" badge, Confirm Interview / Not Interested.
  interview,

  /// Figma 15683:27755 — "Offer" badge, View Details / Not Interested.
  offer,

  /// Figma 15725:67132 — "Offer Accepted" badge, Company Detail section, View Schedule.
  offerAccepted,

  /// No-badge job (not in Figma; same layout as Offer): Request Interview.
  /// Once requested: "Interview Requested" badge + toast, button becomes "Undo Interview Request";
  /// the job list shows the badge too.
  requestInterview,
}

/// Route argument for [AppRoutes.jobDetails].
class JobDetailsArgs {
  const JobDetailsArgs(
    this.variant, {
    this.showToast = false,
    this.showReward = false,
    this.showInviteSheet = false,
    this.jobTitle,
  });

  final JobDetailsVariant variant;

  /// Offer Accepted only: show "Great! Your offering job confirmed." on open.
  final bool showToast;

  /// Offer Accepted only: show the "+1000 PP" reward popup on open (Figma 24538:74889).
  final bool showReward;

  /// Interview only: open the "Ready for Your Invitation?" sheet on arrival
  /// (guided tutorial Back).
  final bool showInviteSheet;

  /// Request interview only: which job list card to update (null from the States switcher).
  final String? jobTitle;
}

/// Job details. Opens from a job card (Interview) or the job-offer notification (Offer).
class JobDetailsScreen extends StatefulWidget {
  const JobDetailsScreen({
    super.key,
    this.args = const JobDetailsArgs(JobDetailsVariant.interview),
  });

  final JobDetailsArgs args;

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  late bool _toast = widget.args.showToast;
  late bool _requested = JobsMock.interviewRequested.value.contains(widget.args.jobTitle);

  /// Mark / undo. Toast only when marking.
  void _toggleInterviewRequest() {
    final value = !_requested;
    final title = widget.args.jobTitle;
    if (title != null) JobsMock.setInterviewRequested(title, value);
    setState(() {
      _requested = value;
      _toast = value;
    });
  }

  JobDetailsVariant get _variant => widget.args.variant;

  /// Guided tutorial: content gently "peeks" up and back until the user scrolls,
  /// so it's obvious the page scrolls.
  final _scroll = ScrollController();
  Timer? _nudgeTimer;
  bool _userScrolled = false;
  bool _returningToTop = false;

  void _onWalkStep() {
    _nudgeTimer?.cancel();
    // Request Interview sits at the very end: scroll fully down so it's not cut off.
    if (Walkthrough.step.value == WalkStep.requestInterview && _scroll.hasClients) {
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      return;
    }
    if (Walkthrough.step.value != WalkStep.scrollDetails) return;
    // Back from Request Interview (v2): return to the top and start over.
    if (_scroll.hasClients && _scroll.offset > 0) {
      _userScrolled = false;
      _returningToTop = true;
      _scroll
          .animateTo(0, duration: const Duration(milliseconds: 300), curve: Curves.easeOut)
          .whenComplete(() => _returningToTop = false);
    }
    Future.delayed(const Duration(milliseconds: 700), _nudge);
    _nudgeTimer = Timer.periodic(const Duration(milliseconds: 3000), (_) => _nudge());
  }

  Future<void> _nudge() async {
    if (!mounted || _userScrolled || !_scroll.hasClients) return;
    if (Walkthrough.step.value != WalkStep.scrollDetails) return;
    await _scroll.animateTo(90, duration: const Duration(milliseconds: 450), curve: Curves.easeOut);
    if (!mounted || _userScrolled || !_scroll.hasClients) return;
    await _scroll.animateTo(0, duration: const Duration(milliseconds: 450), curve: Curves.easeIn);
  }

  @override
  void dispose() {
    Walkthrough.step.removeListener(_onWalkStep);
    _nudgeTimer?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    Walkthrough.step.addListener(_onWalkStep);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onWalkStep());
    if (widget.args.showInviteSheet) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) InterviewInviteSheet.show(context);
      });
    }
    if (widget.args.showReward) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) RewardPopup.show(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isInterview = _variant == JobDetailsVariant.interview;
    // Guided tutorial: Request Interview isn't sticky; it sits at the end of the details,
    // so the user scrolls to it.
    final inlineRequestBar = Walkthrough.isActive && _variant == JobDetailsVariant.requestInterview;
    final requestBar = _RequestInterviewBar(
      requested: _requested,
      onToggle: _toggleInterviewRequest,
    );
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.grey50,
        bottomNavigationBar: switch (_variant) {
          JobDetailsVariant.interview => _NoteActionBar(
            icon: PmIcons.calendarAi,
            text: 'You invited to a call interview at ',
            boldText: JobDetailsMock.interviewDate,
            primaryLabel: 'Confirm Interview',
            primaryStep: WalkStep.confirmInterview,
            onPrimary: () => InterviewInviteSheet.show(context),
          ),
          JobDetailsVariant.offer => _NoteActionBar(
            icon: PmIcons.briefcaseAi,
            text: 'Company sent you offer to start working at ',
            boldText: OfferMock.offerNoteDate,
            primaryLabel: 'View Details',
            primaryStep: WalkStep.viewDetails,
            onPrimary: () => Navigator.of(context).pushNamed(AppRoutes.offerDetails),
          ),
          JobDetailsVariant.offerAccepted => const _ViewScheduleBar(),
          JobDetailsVariant.requestInterview => inlineRequestBar ? null : requestBar,
        },
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _TopBar(),
            Expanded(
              // Guided tutorial: user scrolls the details to the end before Request Interview.
              child: WalkTarget(
                step: WalkStep.scrollDetails,
                completeOnTap: false,
                child: NotificationListener<ScrollNotification>(
                  onNotification: (n) {
                    // Ignore our own scroll back to the top (v2 Back).
                    if (_returningToTop) return false;
                    // Mouse wheel sends no UserScrollNotification; nudges stay under 100px.
                    if (n is UserScrollNotification || n.metrics.pixels > 100) {
                      _userScrolled = true;
                    }
                    if (_userScrolled && n.metrics.extentAfter < 24) {
                      Walkthrough.complete(WalkStep.scrollDetails);
                    }
                    return false;
                  },
                  child: Stack(
                    children: [
                      SingleChildScrollView(
                        controller: _scroll,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _Hero(
                              badge: switch (_variant) {
                                JobDetailsVariant.interview => const PmBadge(
                                  label: 'Interview',
                                  tone: PmBadgeTone.info,
                                ),
                                JobDetailsVariant.offer => const PmBadge(
                                  label: 'Offer',
                                  tone: PmBadgeTone.success,
                                ),
                                JobDetailsVariant.offerAccepted => const PmBadge(
                                  label: 'Offer Accepted',
                                  tone: PmBadgeTone.success,
                                ),
                                JobDetailsVariant.requestInterview when _requested => const PmBadge(
                                  label: 'Interview Requested',
                                  tone: PmBadgeTone.grey,
                                ),
                                JobDetailsVariant.requestInterview => null,
                              },
                            ),
                            if (_variant == JobDetailsVariant.offerAccepted) ...[
                              const DetailSectionHeader('Company Detail'),
                              const DetailRows(
                                children: [
                                  DetailInfoRow(
                                    info: DetailInfo(
                                      icon: PmIcons.buildings,
                                      label: 'Company Name',
                                      value: OfferMock.acceptedCompany,
                                    ),
                                  ),
                                  DetailInfoRow(
                                    info: DetailInfo(
                                      icon: PmIcons.smsOrange,
                                      label: 'Email',
                                      value: OfferMock.acceptedEmail,
                                    ),
                                  ),
                                  JobLocationRow(),
                                  ContactPersonRow(),
                                ],
                              ),
                            ],
                            const DetailSectionHeader('About The Job'),
                            _AboutJob(collapsed: !isInterview),
                            const DetailSectionHeader('Task That You Will Do'),
                            DetailRows(
                              children: [
                                for (final (i, cat) in JobDetailsMock.tasks.indexed)
                                  _TaskCategoryRow(category: cat, initiallyOpen: i == 0),
                              ],
                            ),
                            const DetailSectionHeader('Job Preference'),
                            if (isInterview)
                              _infoRows(JobDetailsMock.jobPreference)
                            else
                              DetailRows(
                                children: [
                                  for (final r in JobDetailsMock.offerJobPreference)
                                    DetailInfoRow(info: r),
                                  // Offer: location row with map. Accepted: plain row (map is in Company Detail).
                                  if (_variant == JobDetailsVariant.offer ||
                                      _variant == JobDetailsVariant.requestInterview)
                                    const JobLocationRow()
                                  else
                                    const DetailInfoRow(info: OfferMock.location),
                                ],
                              ),
                            if (isInterview) ...[
                              const DetailSectionHeader('Candidate Requirements'),
                              _infoRows(JobDetailsMock.candidateRequirements),
                            ],
                            const DetailSectionHeader('Commute Option & Distance'),
                            _infoRows(
                              isInterview ? JobDetailsMock.commute : JobDetailsMock.offerCommute,
                            ),
                            const DetailSectionHeader('Benefit that you will get'),
                            _infoRows(
                              isInterview ? JobDetailsMock.benefits : JobDetailsMock.offerBenefits,
                            ),
                            if (inlineRequestBar) ...[
                              const SizedBox(height: AppSpacing.md),
                              requestBar,
                              // Room below the button so the phone's rounded corners don't clip it.
                              Container(height: AppSpacing.lg, color: AppColors.white),
                            ],
                          ],
                        ),
                      ),
                      if (_toast)
                        Positioned(
                          left: 16,
                          right: 16,
                          bottom: 16,
                          child: Center(
                            child: _Toast(
                              message: _variant == JobDetailsVariant.requestInterview
                                  ? 'Interview requested.'
                                  : 'Great! Your offering job confirmed.',
                              onClose: () => setState(() => _toast = false),
                            ),
                          ),
                        ),
                    ],
                  ),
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
  const _Hero({required this.badge});

  /// Null → no badge (job not marked yet).
  final Widget? badge;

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
                  child: SvgPicture.asset(
                    'assets/images/jobs/detail_bg_color.svg',
                    height: 198,
                    fit: BoxFit.fill,
                  ),
                ),
                Positioned(
                  top: -26,
                  child: Image.asset(
                    'assets/images/jobs/detail_illustration.png',
                    width: 325,
                    height: 143,
                    fit: BoxFit.cover,
                  ),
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
                      if (badge != null) ...[const SizedBox(height: 4), badge!],
                    ],
                  ),
                ),
                const Positioned(top: 151, left: 16, right: 16, child: _CitySalaryCard()),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            child: _MatchScore(
              percent: Walkthrough.isActive
                  ? JobsMock.tutorialJob.matchPercent
                  : JobDetailsMock.matchPercent,
            ),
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
  const _AboutJob({this.collapsed = false});

  /// Offer screens start closed with a one-line preview.
  final bool collapsed;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: CollapsibleBlock(
        title: 'Job description',
        initiallyOpen: !collapsed,
        collapsedPreview: Text(
          OfferMock.descriptionPreview,
          style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey500),
        ),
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

/// Fixed bottom bar: yellow-icon note + primary button + "Not Interested".
class _NoteActionBar extends StatelessWidget {
  const _NoteActionBar({
    required this.icon,
    required this.text,
    required this.boldText,
    required this.primaryLabel,
    this.onPrimary,
    this.primaryStep,
  });

  final String icon;
  final String text;
  final String boldText;
  final String primaryLabel;
  final VoidCallback? onPrimary;

  /// Guided tutorial step for the primary button.
  final WalkStep? primaryStep;

  @override
  Widget build(BuildContext context) {
    return _BottomBar(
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
                child: PmIcon(icon, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
                    children: [
                      TextSpan(text: text),
                      TextSpan(text: boldText, style: AppTextStyles.bodySmallSemiBold),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _maybeTarget(primaryStep, PmPillButton(label: primaryLabel, onPressed: onPrimary ?? () {})),
        const SizedBox(height: AppSpacing.sm),
        PmPillButton(label: 'Not Interested', tone: PmPillTone.secondary, onPressed: () {}),
      ],
    );
  }
}

/// Offer Accepted bottom bar: outline "View Schedule" → offer details sheet.
class _ViewScheduleBar extends StatelessWidget {
  const _ViewScheduleBar();

  @override
  Widget build(BuildContext context) {
    return _BottomBar(
      children: [
        PmPillButton(
          label: 'View Schedule',
          tone: PmPillTone.outline,
          onPressed: () => ViewScheduleSheet.show(context),
        ),
      ],
    );
  }
}

/// No-badge job: "Request Interview" ↔ "Undo Interview Request".
class _RequestInterviewBar extends StatelessWidget {
  const _RequestInterviewBar({required this.requested, required this.onToggle});

  final bool requested;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return _BottomBar(
      children: [
        WalkTarget(
          step: WalkStep.requestInterview,
          child: PmPillButton(
            label: requested ? 'Undo Interview Request' : 'Request Interview',
            tone: requested ? PmPillTone.secondary : PmPillTone.primary,
            onPressed: onToggle,
          ),
        ),
      ],
    );
  }
}

Widget _maybeTarget(WalkStep? step, Widget child) =>
    step == null ? child : WalkTarget(step: step, child: child);

/// White bar with a grey top line.
class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.children});

  final List<Widget> children;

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
            children: children,
          ),
        ),
      ),
    );
  }
}

/// Dark pill toast with a tick + close.
class _Toast extends StatelessWidget {
  const _Toast({required this.message, required this.onClose});

  final String message;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: AppColors.grey800, borderRadius: BorderRadius.circular(200)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PmIcon(PmIcons.tickCircleWhite, size: 20),
          const SizedBox(width: 4),
          Text(message, style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.white)),
          const SizedBox(width: 12),
          GestureDetector(onTap: onClose, child: const PmIcon(PmIcons.closeWhite, size: 20)),
        ],
      ),
    );
  }
}
