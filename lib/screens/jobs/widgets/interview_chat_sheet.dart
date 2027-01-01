import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app_routes.dart';
import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../components/pm_toast.dart';
import '../../../data/mock/job_details_mock.dart';
import '../../../data/mock/jobs_mock.dart';
import '../../../prototype/prototype_states.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import '../../../walkthrough/walkthrough.dart';
import '../job_details_screen.dart';
import 'request_interview_widgets.dart';

/// Chat with the company, opened after "Request Interview" (tutorial v5):
/// job name header, "Interview requested" divider, job card and the
/// applicant's request message, sent automatically (slides up, chat sound). The company then types and sends an interview
/// invitation card; tapping it opens Job details (Interview) with the
/// "Ready for Your Invitation?" sheet already open. Reply field is for
/// show only. Outside the tutorial the company doesn't reply: after the request a
/// divider says the applicant will be notified once the company invites them.
class InterviewChatSheet extends StatefulWidget {
  const InterviewChatSheet({super.key, required this.jobTitle});

  final String jobTitle;

  static Future<void> show(BuildContext context, {required String jobTitle}) =>
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        // Guided tutorial: closed with the back arrow only.
        enableDrag: !Walkthrough.isActive,
        isDismissible: !Walkthrough.isActive,
        backgroundColor: AppColors.white,
        barrierColor: AppColors.black.withValues(alpha: 0.2),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        clipBehavior: Clip.antiAlias,
        // Slower slide-up so the chat clearly comes from the bottom.
        sheetAnimationStyle: const AnimationStyle(
          duration: Duration(milliseconds: 550),
          curve: Curves.easeOutCubic,
        ),
        builder: (_) => WalkPopup(child: InterviewChatSheet(jobTitle: jobTitle)),
      );

  @override
  State<InterviewChatSheet> createState() => _InterviewChatSheetState();
}

enum _Reply { none, typing, sent }

class _InterviewChatSheetState extends State<InterviewChatSheet> {
  var _reply = _Reply.none;
  final _timers = <Timer>[];
  final _player = AudioPlayer();

  late final _message =
      'Hi! I’m interested in the ${widget.jobTitle} job and would like to request an '
      'interview.';

  /// The message has been sent (bubble in the chat).
  var _sent = false;

  /// "You'll be notified…" divider shown under the request.
  var _notice = false;

  /// New user flow, version B: progress and next jobs under the notice.
  var _next = false;

  /// Versions C and D: toast with the requests left, at the top of the screen above
  /// the chat; hides by itself.
  OverlayEntry? _requestsToast;

  /// Only the guided tutorial gets an instant company reply.
  final _companyReplies = Walkthrough.isActive;

  /// Tutorial: the chat scrolls up when the invitation arrives, so its tooltip
  /// fits below the card without covering anything.
  final _scroll = ScrollController();

  /// Version C: between my message, what happens next and the jobs.
  static const _sectionGap = 40.0;

  /// Room under the invitation card for its tooltip (tutorial only).
  static const _tipRoom = 200.0;

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void initState() {
    super.initState();
    // Tutorial moved past the invitation card (tapped, or Next): open it. Covers a
    // tap that lands before the card's highlight is ready.
    Walkthrough.step.addListener(_onWalkStep);
    // Sheet slides up → message is sent automatically (slides up into the chat,
    // sound) → the company types → invitation arrives.
    _timers
      ..add(Timer(const Duration(milliseconds: 650), _send))
      ..add(
        Timer(const Duration(milliseconds: 1400), () {
          if (mounted) setState(() => _notice = true);
        }),
      );
    if (newUserPush) {
      _timers.add(
        Timer(const Duration(milliseconds: 2300), () {
          if (mounted) setState(() => _next = true);
        }),
      );
    }
    if (newUserCalmChat) {
      _timers
        ..add(Timer(const Duration(milliseconds: 3000), _showRequestsToast))
        ..add(Timer(const Duration(milliseconds: 9000), _hideRequestsToast));
    }
    if (!_companyReplies) return;
    _timers
      ..add(Timer(const Duration(milliseconds: 1800), () => _set(_Reply.typing)))
      ..add(
        Timer(const Duration(milliseconds: 3600), () {
          _set(_Reply.sent);
          _scrollToEnd();
          // Interview invitation received.
          if (mounted) _player.play(AssetSource('sounds/live_chat.mp3'));
        }),
      );
  }

  void _send() {
    if (!mounted) return;
    _player.play(AssetSource('sounds/live_chat.mp3'));
    setState(() => _sent = true);
  }

  void _showRequestsToast() {
    if (!mounted) return;
    final entry = OverlayEntry(
      builder: (context) => Positioned(
        left: 16,
        right: 16,
        top: MediaQuery.paddingOf(context).top + AppSpacing.md,
        child: _SlideUp(
          fromTop: true,
          child: Material(
            type: MaterialType.transparency,
            child: Center(
              child: PmToast(
                message: '${JobsMock.requestsLeft} of ${JobsMock.requestLimit} requests left',
                detail: 'Resets after a reply, or in ${JobsMock.requestDays} days',
                onClose: _hideRequestsToast,
              ),
            ),
          ),
        ),
      ),
    );
    _requestsToast = entry;
    Overlay.of(context).insert(entry);
  }

  void _hideRequestsToast() {
    _requestsToast?.remove();
    _requestsToast = null;
  }

  void _set(_Reply value) {
    if (mounted) setState(() => _reply = value);
  }

  @override
  void dispose() {
    _hideRequestsToast();
    for (final t in _timers) {
      t.cancel();
    }
    _player.dispose();
    _scroll.dispose();
    Walkthrough.step.removeListener(_onWalkStep);
    super.dispose();
  }

  void _onWalkStep() {
    if (Walkthrough.step.value == WalkStep.approveSchedule) _openInvite();
  }

  /// Versions C and D: closes the chat and Job details, back to Jobs for You.
  void _exploreJobs() =>
      Navigator.of(context)
          .popUntil((route) => route.settings.name == AppRoutes.jobs || route.isFirst);

  /// Version C: another job from the chat, in place of this one; back goes to Jobs for You.
  void _openJob(JobMatch job) {
    final nav = Navigator.of(context);
    nav.pop();
    nav.pushReplacementNamed(
      AppRoutes.jobDetails,
      arguments: JobDetailsArgs(JobDetailsVariant.requestInterview, jobTitle: job.title, job: job),
    );
  }

  var _opened = false;

  void _openInvite() {
    if (_opened || !mounted) return;
    _opened = true;
    final nav = Navigator.of(context);
    nav.pop();
    nav.pushNamed(
      AppRoutes.jobDetails,
      arguments: const JobDetailsArgs(JobDetailsVariant.interview, showInviteSheet: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height * 0.88;
    return SizedBox(
      height: height,
      child: Column(
        children: [
          _Header(title: widget.jobTitle),
          const Divider(height: 1, thickness: 1, color: AppColors.grey200),
          Expanded(
            child: ListView(
              controller: _scroll,
              padding: EdgeInsets.fromLTRB(16, 20, 16, _reply == _Reply.sent ? _tipRoom : 16),
              children: [
                const _EventDivider(label: 'Interview requested', time: 'Today 9:42 AM'),
                const SizedBox(height: 16),
                _JobCard(title: widget.jobTitle),
                const SizedBox(height: 20),
                if (_sent)
                  _SlideUp(
                    child: _MyMessage(text: _message, time: 'Just now'),
                  ),
                if (_notice) ...[
                  SizedBox(height: newUserJobsInChat ? _sectionGap : 20),
                  _SlideUp(
                    child: newUserCalmChat
                        ? const ChatNextSteps()
                        : const _NoticeDivider(
                            text: 'You’ll be notified once the company invites you to an interview',
                          ),
                  ),
                ],
                if (_next) ...[
                  SizedBox(height: newUserJobsInChat ? _sectionGap : AppSpacing.lg),
                  _SlideUp(
                    // Version C: three jobs first. Version D: no jobs in the chat.
                    child: newUserCalmChat
                        ? Column(
                            children: [
                              if (newUserJobsInChat) ChatJobs(onOpen: _openJob),
                              PmPillButton(
                                label: 'Explore more jobs',
                                tone: newUserJobsInChat
                                    ? PmPillTone.tertiary
                                    : PmPillTone.secondary,
                                trailingIcon: PmIcons.arrowRight20,
                                fullWidth: false,
                                onPressed: _exploreJobs,
                              ),
                            ],
                          )
                        : NextJobs(requestedTitle: widget.jobTitle),
                  ),
                ],
                if (_reply == _Reply.typing) ...[
                  const SizedBox(height: 16),
                  const _SlideUp(child: _CompanyRow(child: _TypingBubble())),
                ],
                if (_reply == _Reply.sent) ...[
                  const SizedBox(height: 16),
                  const _CompanyRow(
                    time: 'Just now',
                    child: _Bubble(
                      text:
                          'Hi! Thanks for your interest. We’d like to invite you to a '
                          'phone call interview.',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.only(left: _CompanyRow.indent),
                    child: WalkTarget(
                      step: WalkStep.openChatInvite,
                      child: _InviteCard(onTap: _openInvite),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1, color: AppColors.grey200),
          const _ReplyBar(),
        ],
      ),
    );
  }
}

/// New chat message: slides up from the bottom and fades in ([fromTop]: down from the top).
class _SlideUp extends StatelessWidget {
  const _SlideUp({required this.child, this.fromTop = false});

  final Widget child;
  final bool fromTop;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      builder: (_, t, child) => Opacity(
        opacity: t.clamp(0, 1),
        child: Transform.translate(offset: Offset(0, (fromTop ? -80 : 80) * (1 - t)), child: child),
      ),
      child: child,
    );
  }
}

/// Back arrow + job name.
class _Header extends StatelessWidget {
  const _Header({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 16, 12),
      child: Row(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => Navigator.of(context).pop(),
            child: const SizedBox(
              width: 40,
              height: 40,
              child: Center(child: PmIcon(PmIcons.back, size: 20)),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.bodyXLargeSemiBold.copyWith(color: AppColors.grey900),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

/// ——— Interview requested • Today 9:42 AM ———
class _EventDivider extends StatelessWidget {
  const _EventDivider({required this.label, required this.time});

  final String label;
  final String time;

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600);
    const line = Expanded(child: Divider(height: 1, thickness: 1, color: AppColors.grey200));
    return Row(
      children: [
        line,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: label),
                const TextSpan(
                  text: '  •  ',
                  style: TextStyle(color: AppColors.grey300),
                ),
                TextSpan(text: time),
              ],
            ),
            style: style,
          ),
        ),
        line,
      ],
    );
  }
}

/// ——— You'll be notified once … ——— (text wraps, centred between the lines).
class _NoticeDivider extends StatelessWidget {
  const _NoticeDivider({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    const line = Expanded(child: Divider(height: 1, thickness: 1, color: AppColors.grey200));
    return Row(
      children: [
        line,
        Flexible(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
            ),
          ),
        ),
        line,
      ],
    );
  }
}

/// Orange briefcase tile, "Interview request", job name.
class _JobCard extends StatelessWidget {
  const _JobCard({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.grey200),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.orange50,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: const PmIcon(PmIcons.briefcaseOrange, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Interview request',
                  style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600),
                ),
                const SizedBox(height: 2),
                Text(
                  title,
                  style: AppTextStyles.bodyLargeSemiBold.copyWith(color: AppColors.grey900),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Applicant's own message: grey bubble on the right, time under it.
class _MyMessage extends StatelessWidget {
  const _MyMessage({required this.text, required this.time});

  final String text;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.75),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.grey100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              text,
              style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey900),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(time, style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600)),
      ],
    );
  }
}

/// Company avatar (yellow circle, building) on the left, message beside it,
/// time under it.
class _CompanyRow extends StatelessWidget {
  const _CompanyRow({required this.child, this.time});

  final Widget child;
  final String? time;

  static const _avatar = 32.0;
  static const _gap = 8.0;
  static const indent = _avatar + _gap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: _avatar,
              height: _avatar,
              decoration: const BoxDecoration(color: AppColors.primary600, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: const PmIcon(PmIcons.building03, size: 16),
            ),
            const SizedBox(width: _gap),
            Flexible(child: child),
          ],
        ),
        if (time != null) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: indent),
            child: Text(
              time!,
              style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
            ),
          ),
        ],
      ],
    );
  }
}

/// Grey message bubble (company side).
class _Bubble extends StatelessWidget {
  const _Bubble({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(color: AppColors.grey100, borderRadius: BorderRadius.circular(12)),
      child: Text(text, style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey900)),
    );
  }
}

/// "…" typing indicator: three dots fading in turn.
class _TypingBubble extends StatefulWidget {
  const _TypingBubble();

  @override
  State<_TypingBubble> createState() => _TypingBubbleState();
}

class _TypingBubbleState extends State<_TypingBubble> with SingleTickerProviderStateMixin {
  late final _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
    ..repeat();

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(color: AppColors.grey100, borderRadius: BorderRadius.circular(12)),
      child: AnimatedBuilder(
        animation: _anim,
        builder: (_, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 3; i++) ...[
              if (i > 0) const SizedBox(width: 4),
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: (_anim.value * 3).floor() == i ? AppColors.grey600 : AppColors.grey300,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Interview invitation card: calendar tile, type, date and time, arrow.
class _InviteCard extends StatelessWidget {
  const _InviteCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.grey200),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary600,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const PmIcon(PmIcons.calendar24, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Interview invitation',
                    style: AppTextStyles.bodyLargeSemiBold.copyWith(color: AppColors.grey900),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${JobDetailsMock.inviteType} · ${JobDetailsMock.inviteDate}, '
                    '${JobDetailsMock.inviteTime}',
                    style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const PmIcon(PmIcons.arrowRight20, size: 20),
          ],
        ),
      ),
    );
  }
}

/// Attach icon, "Type a reply…", send button (not functional).
class _ReplyBar extends StatelessWidget {
  const _ReplyBar();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
        child: Row(
          children: [
            const PmIcon(PmIcons.paperclip2, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Type a reply…',
                style: AppTextStyles.bodyLargeRegular.copyWith(color: AppColors.grey400),
              ),
            ),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.grey100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.grey200),
              ),
              alignment: Alignment.center,
              child: const PmIcon(PmIcons.send2, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}
