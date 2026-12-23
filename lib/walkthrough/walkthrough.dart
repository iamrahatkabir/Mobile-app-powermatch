import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../data/mock/jobs_mock.dart';
import '../prototype/prototype_states.dart';
import '../screens/auth/login_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/jobs/job_details_screen.dart';
import '../screens/powershop/powershop_screen.dart';

/// Guided tutorial for an applicant's first login (sample data only).
/// Flow: Jobs → job details (Request Interview) → interview invitation
/// (push → View Interview → Confirm → Approve Schedule) → interview completed →
/// offer push → offer steps 1–4 → reward → PowerShop purchase → Home (Candidate) →
/// Spin the wheel → "You're all set".
enum WalkStep {
  welcome(null),
  openJob(
    'This job is a 96% match for you. Tap to open it.',
    v2Hint: 'Jobs that fit your skills. This one is a 96% match.',
  ),
  requestInterview(
    'Like it? Request an interview.',
    v2Hint: 'Requesting an interview tells the company you’re interested in the job.',
  ),
  // v5 only: the request opens a chat; the company replies with an invitation
  // card there (instead of waiting + push + Notifications).
  openChatInvite(
    'The company invited you to an interview. Tap the invitation.',
    v2Hint:
        'When a company invites you, the invitation shows up in your chat. '
        'You also get a notification on your phone.',
  ),
  waiting(
    'Interview requested!',
    v2Note:
        'Companies can take a few days to reply. You get a notification when one invites '
        'you to an interview or sends you an offer.',
    note:
        'In real life this can take a few days. We’ll notify you when a company '
        'invites you to an interview or sends you an offer.',
  ),
  openInvite(
    'The company invited you to an interview. Tap the notification.',
    v2Hint: 'When a company invites you to an interview, you get a notification.',
  ),
  viewInterview(
    'You got an interview invitation! Open it.',
    v2Hint: 'Interview invitations and job offers are collected in your notifications.',
  ),
  confirmInterview(
    'They want a phone call. Interviews can also be in person or on Google Meet. '
    'Confirm it.',
    v2Hint:
        'Interviews can be a phone call, in person or on Google Meet. This one is a phone call.',
  ),
  approveSchedule(
    'Check the date and time, then approve.',
    v2Hint: 'The interview date, time and type. Approving confirms it with the company.',
  ),
  interviewDone(
    'Interview completed!',
    v2Note:
        'After the interview the company decides. If they want to hire you, you get a '
        'job offer.',
    note:
        'In real life the company decides after the interview. '
        'We’ll notify you if they send you an offer.',
  ),
  openNotification(
    'The company sent you an offer. Tap the notification.',
    v2Hint: 'When a company wants to hire you, you get a job offer notification.',
  ),
  viewOffer(
    'You got a job offer! Open it.',
    v2Hint: 'Your job offer is waiting in your notifications.',
  ),
  viewDetails(
    'See what the company is offering.',
    v2Hint: 'The offer shows what the company is offering you.',
  ),
  acceptOffer(
    'Looks good. Accept the offer.',
    v2Hint: 'The offer details: company, hourly rate, start date and job location.',
  ),
  submitInfo(
    'We filled in your info. Submit it.',
    v2Hint: 'Your info is needed before signing the contract. Here it’s filled in for you.',
  ),
  signContract(
    'Your contract is ready. Sign it.',
    v2Hint: 'Your employment contract, signed right in the app.',
  ),
  startEarning(
    'You’re hired! Tap Start Earning.',
    v2Hint: 'You’re hired! Your company, start date and first workday, all in one place.',
  ),
  goToPowerShop(
    'You earned 1,000 PowerPoints. Let’s spend them on gift cards!',
    v2Hint:
        'Getting hired earns you PowerPoints, which you can spend on gift cards in the PowerShop.',
  ),
  openGiftCard(
    'Pick a gift card.',
    v2Hint: 'The PowerShop has gift cards you can get with your PowerPoints.',
  ),
  purchase(
    'Buy it with your PowerPoints.',
    v2Hint: 'Each gift card shows its cost and how to redeem it.',
  ),
  gotIt('Done! Your reward is on its way.', v2Hint: 'Your gift card is on its way.'),
  openSpin(
    'You’re hired, so you get a free spin every week. Tap Spin now!',
    v2Hint: 'Hired candidates get a free spin every week.',
  ),
  spinNow(
    'Spin the wheel and win bonus PowerPoints!',
    v2Hint: 'The wheel gives bonus PowerPoints or prizes, one spin per week.',
  ),
  spinWon(
    'You won 50 PowerPoints! Tap Got it.',
    v2Hint: 'Your prize is added to your PowerPoints balance.',
  );

  const WalkStep(this.hint, {this.note, this.v2Hint, this.v2Note});

  final String? hint;

  /// v2 tooltip text: explains what the screen is about (no "tap this").
  final String? v2Hint;
  final String? v2Note;

  String? get tipHint => (Walkthrough.v5 ? _v5Hint : null) ?? v2Hint ?? hint;

  /// v5 tooltip text where it differs (steps merged in v5).
  String? get _v5Hint => switch (this) {
    // Sample-data note merged into the first tooltip.
    openJob => 'This guided tutorial uses sample jobs. This one fits your skills: a 96% match.',
    // "Pick a gift card" (PowerShop) is merged in here.
    purchase =>
      'Swap your PowerPoints for gift cards in the PowerShop. Each one shows its cost '
          'and how to redeem it.',
    // "Interview completed!" is merged in here.
    approveSchedule =>
      'The interview date, time and type. Approve it, and after the interview the '
          'company decides. If they want to hire you, you get a job offer.',
    _ => null,
  };
  String? get tipNote => v2Note ?? note;

  /// Extra line under the hint on "time passes" cards.
  final String? note;

  /// Time passes here (no button): v1 moves on by itself, v2 waits for Next.
  bool get isWait => this == waiting || this == interviewDone;

  /// A push notification slides in from the top; tapping it opens Notifications.
  bool get isPush => this == openInvite || this == openNotification;

  /// Reward popup has its own dark backdrop and its card sits above the button:
  /// no extra dim, hint goes below.
  bool get onPopup => this == goToPowerShop;

  /// v4: what Patrick, the guide, says at this step (his own words, not the
  /// tooltip copy).
  String get patrickSays => switch (this) {
    welcome || openJob =>
      'Hi, I’m Patrick! I’ll show you around. These jobs match your skills, '
          'and this one is a 96% match.',
    requestInterview =>
      'Like what you see? Requesting an interview tells the company you’re interested.',
    openChatInvite => 'The company replied in the chat with an interview invitation!',
    waiting =>
      'Nice! Now the company takes a look. In real life this can take a few days, '
          'and I’ll let you know when they reply.',
    openInvite => 'Look at that, the company wants to talk to you!',
    viewInterview => 'Your interview invitations and job offers all land in your notifications.',
    confirmInterview =>
      'Interviews can be a phone call, in person or on Google Meet. This one is a phone call.',
    approveSchedule =>
      'Here’s the date, time and type. Approving it lets the company know you’ll be there.',
    interviewDone =>
      'Interview done, well played! Now the company decides. If they like you, '
          'an offer is on its way.',
    openNotification => 'A new notification. I have a feeling it’s good news!',
    viewOffer => 'They want to hire you! Your job offer is right here.',
    viewDetails => 'Let’s see what the company is offering you.',
    acceptOffer => 'Company, hourly rate, start date and location, all in one place.',
    submitInfo => 'The company needs a few details before the contract. I filled them in for you.',
    signContract => 'This is your contract. You can sign it right here in the app.',
    startEarning =>
      'You’re hired, congrats! Your company, start date and first workday are all here.',
    goToPowerShop =>
      'Getting hired earned you 1,000 PowerPoints. Let’s go spend them on gift cards!',
    openGiftCard => 'Welcome to the PowerShop! Swap your PowerPoints for gift cards.',
    purchase => 'Each gift card shows what it costs and how to redeem it.',
    gotIt => 'Done! Your gift card is on its way.',
    openSpin => 'One more thing: hired workers get a free spin every week.',
    spinNow => 'Give it a spin! Bonus PowerPoints and prizes are waiting.',
    spinWon => 'You won! Your prize goes straight to your PowerPoints.',
  };

  /// v4: Patrick's pose for this step.
  String get characterPose => switch (this) {
    welcome || openJob || spinNow => 'welcome',
    requestInterview || openChatInvite || approveSchedule || viewDetails || gotIt => 'like',
    waiting || interviewDone => 'waiting',
    openInvite || openNotification => 'notification',
    viewInterview || viewOffer || acceptOffer || purchase => 'explain',
    confirmInterview => 'phone-call',
    submitInfo || signContract => 'contract',
    startEarning => 'hired',
    goToPowerShop || spinWon => 'rewards',
    openGiftCard || openSpin => 'shop',
  };

  /// Hint at the top of the screen (no arrow) so it doesn't cover what to read,
  /// e.g. the interview date/time on the invitation sheet.
  bool get hintAtTop => this == approveSchedule;

  /// Tooltip/hint sits above the popup so all its details stay visible.
  bool get tipAbovePopup =>
      this == approveSchedule || this == gotIt || this == spinNow || this == spinWon;
}

/// Tutorial state. Screens wrap the element to tap in a [WalkTarget].
class Walkthrough {
  Walkthrough._();

  /// Current step; null when the tutorial isn't running.
  static final step = ValueNotifier<WalkStep?>(null);

  /// Set by the "Walkthrough" link: the next Sign In starts the tutorial.
  static bool armed = false;

  /// Version 2: no overlay; the user drives the tutorial from the tooltip
  /// (Next / Back / close to skip) instead of tapping the screen.
  static bool get v2 => version >= 2;

  /// Version 3: glass tooltip (v4 and v5 keep it too).
  static bool get v3 => version >= 3;

  /// Version 4: copy of v3 plus a guide character in the tooltip.
  static bool get v4 => version == 4;

  /// Version 5: copy of v3 (glass tooltip, no character) to design on.
  static bool get v5 => version == 5;

  /// Which tutorial runs: 1–5.
  static int version = 1;

  /// Which tutorial link is running (1 = v1, 2 = v2), for the States switcher.
  static final running = ValueNotifier<int?>(null);

  /// Tracks open pages so v2 "Back" can rebuild an earlier step's screens.
  static final navObserver = _PageObserver();

  /// True while v2 "Next" sends its pretend tap (the tap blocker lets it through).
  static bool simulatingTap = false;

  static final _history = <_Snapshot>[];
  static int _pointer = 900000;

  /// v2: is there a step to go back to?
  static bool get canGoBack => _history.isNotEmpty;

  static bool get isActive => step.value != null;

  static final _targets = <WalkStep, List<WalkTargetState>>{};
  static final _player = AudioPlayer();
  static Timer? _timer;

  /// Opens Login; signing in starts tutorial [version] (1–4).
  static void arm({int version = 1}) {
    stop();
    armed = true;
    Walkthrough.version = version;
    running.value = version;
    appNavigatorKey.currentState?.pushNamedAndRemoveUntil(
      AppRoutes.login,
      (_) => false,
      arguments: LoginScreen.prefilledArg,
    );
  }

  /// App launch: Splash → Login, and Sign In starts the tutorial (v5 = final version).
  static void armOnLaunch({int version = 5}) {
    armed = true;
    Walkthrough.version = version;
    running.value = version;
  }

  /// After Sign In: sample Jobs for You, straight to the first step (no welcome card).
  static void start() {
    armed = false;
    JobsMock.interviewRequested.value = {};
    currentJobsState.value = JobsState.matches;
    currentOfferState.value = OfferState.canAccept;
    _history.clear();
    step.value = WalkStep.openJob;
  }

  /// Leaves tutorial mode (e.g. the States switcher jumped elsewhere).
  static void stop() {
    _timer?.cancel();
    armed = false;
    _history.clear();
    step.value = null;
    running.value = null;
  }

  /// v2 X on the tooltip: quit the tutorial → Home as an applicant with no job.
  static void quit() {
    stop();
    currentUserState.value = UserState.applicantNoJob;
    appNavigatorKey.currentState?.pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
  }

  /// The user did [done]; move on if it was the current step.
  static void complete(WalkStep done) {
    if (step.value != done) return;
    if (v2) {
      // Screens before the step's action, so Back can return here.
      _history.add(
        _Snapshot(done, List.of(navObserver.pages), Set.of(JobsMock.interviewRequested.value)),
      );
    }
    if (done == WalkStep.gotIt) {
      // After the purchase: hired, so Home shows the candidate design with the Spin banner.
      step.value = WalkStep.openSpin;
      currentUserState.value = UserState.candidateWithJob;
      // Let the sheet close first.
      Future.delayed(const Duration(milliseconds: 350), () {
        appNavigatorKey.currentState?.pushNamedAndRemoveUntil(AppRoutes.home, (_) => false);
      });
      return;
    }
    if (done == WalkStep.spinWon) {
      step.value = null;
      // Let the spin sheet close first, then show the end screen.
      Future.delayed(const Duration(milliseconds: 350), () {
        appNavigatorKey.currentState?.pushNamedAndRemoveUntil(AppRoutes.allSet, (_) => false);
      });
      return;
    }
    var next = WalkStep.values[done.index + 1];
    // v5: the invitation arrives in the chat; its card opens the schedule sheet
    // directly (no waiting, push, Notifications or Confirm Interview). Other
    // versions skip the chat.
    if (next == WalkStep.openChatInvite && !v5) next = WalkStep.waiting;
    if (done == WalkStep.openChatInvite) next = WalkStep.approveSchedule;
    // v5: "Interview completed!" is merged into the schedule tooltip.
    if (next == WalkStep.interviewDone && v5) next = WalkStep.openNotification;
    // v5: View Offer opens Offer Details directly (no View Details step).
    if (done == WalkStep.viewOffer && v5) next = WalkStep.acceptOffer;
    // v5: Accept Offer goes straight to the contract (no Submit Info).
    if (done == WalkStep.acceptOffer && v5) next = WalkStep.signContract;
    // v5: Go to PowerShop opens the gift card directly (no "pick a gift card").
    if (done == WalkStep.goToPowerShop && v5) next = WalkStep.purchase;
    step.value = next;
    if (next.isPush) {
      _player.play(AssetSource('sounds/notification.wav'));
    }
    // v1: the reply arrives by itself; v2: the user taps Next.
    if (next.isWait && !v2) {
      // Long enough to read the note.
      _timer = Timer(const Duration(milliseconds: 5000), () => complete(next));
    }
  }

  /// v2 "Next" on a tap step: taps the target for the user (same as a real tap).
  static void tapAt(Offset globalPosition) {
    final binding = GestureBinding.instance;
    final id = _pointer++;
    simulatingTap = true;
    try {
      binding.handlePointerEvent(PointerDownEvent(pointer: id, position: globalPosition));
      binding.handlePointerEvent(PointerUpEvent(pointer: id, position: globalPosition));
    } finally {
      simulatingTap = false;
    }
  }

  /// v2 "Back": returns to the previous step and its screen.
  static void back() {
    if (_history.isEmpty) return;
    final snap = _history.removeLast();
    _timer?.cancel();
    final nav = appNavigatorKey.currentState;
    final samePages = listEquals(snap.pages, navObserver.pages);
    final sameData = setEquals(snap.requested, JobsMock.interviewRequested.value);
    // Popups and sheets aren't pages: rebuild to close or reopen them.
    final popupOpen = navObserver.hasPopup;
    final needsPopup = const {
      WalkStep.approveSchedule,
      WalkStep.openChatInvite,
      WalkStep.spinNow,
      WalkStep.goToPowerShop,
      WalkStep.purchase,
      WalkStep.gotIt,
    }.contains(snap.step);
    JobsMock.interviewRequested.value = snap.requested;
    step.value = snap.step;
    if (nav == null || (samePages && sameData && !popupOpen && !needsPopup)) {
      return;
    }
    final settings = [for (final p in snap.pages) p.settings];
    for (var i = 0; i < settings.length; i++) {
      final last = i == settings.length - 1;
      var args = settings[i].arguments;
      // A page's popups (invitation sheet, chat, reward) open again only on the
      // top page and only when this step shows them. Page args remember the
      // flags they were opened with (also from an earlier Back), so reset them.
      if (args is JobDetailsArgs) {
        args = JobDetailsArgs(
          args.variant,
          jobTitle: args.jobTitle,
          showToast: args.showToast,
          showReward: last && args.showReward,
          showInviteSheet: last && snap.step == WalkStep.approveSchedule,
          showChatSheet: last && snap.step == WalkStep.openChatInvite,
        );
      }
      if (last && settings[i].name == AppRoutes.powerShop) {
        if (snap.step == WalkStep.purchase) args = PowerShopScreen.productArg;
        if (snap.step == WalkStep.gotIt) args = PowerShopScreen.purchasedArg;
      }
      if (last && settings[i].name == AppRoutes.home && snap.step == WalkStep.spinNow) {
        args = HomeScreen.spinArg;
      }
      final name = settings[i].name!;
      if (i == 0) {
        nav.pushNamedAndRemoveUntil(name, (_) => false, arguments: args);
      } else {
        nav.pushNamed(name, arguments: args);
      }
    }
  }

  /// Where the current step's target is, in [overlay]'s coordinates.
  /// Scrolls the current step's target into view (it may sit off-screen).
  static void revealTarget() {
    final s = step.value;
    if (s == null) return;
    for (final t in _targets[s] ?? const <WalkTargetState>[]) {
      if (!t.mounted) continue;
      Scrollable.ensureVisible(
        t.context,
        alignment: 0.5,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
      return;
    }
  }

  static final _popups = <WalkPopupState>[];

  /// The open popup (bottom sheet) under the tutorial, in [overlay] coordinates.
  static Rect? popupRect(RenderBox overlay) {
    for (final p in _popups.reversed) {
      final rect = p.rectIn(overlay);
      if (rect != null) return rect;
    }
    return null;
  }

  static Rect? targetRect(RenderBox overlay) {
    final s = step.value;
    if (s == null) return null;
    for (final t in _targets[s] ?? const <WalkTargetState>[]) {
      final rect = t.rectIn(overlay);
      if (rect != null) return rect;
    }
    return null;
  }
}

/// Marks the element the user taps at [step]. Tapping it completes the step.
class WalkTarget extends StatefulWidget {
  const WalkTarget({
    super.key,
    required this.step,
    required this.child,
    this.enabled = true,
    this.completeOnTap = true,
    this.scrollIntoView = false,
  });

  final WalkStep step;
  final Widget child;

  /// False while the element can't be used yet (e.g. a disabled button).
  final bool enabled;

  /// False for scroll areas: the screen calls [Walkthrough.complete] itself.
  final bool completeOnTap;

  /// Scroll the page so the target is on screen when its step starts
  /// (e.g. the Spin banner low on Home).
  final bool scrollIntoView;

  @override
  State<WalkTarget> createState() => WalkTargetState();
}

class WalkTargetState extends State<WalkTarget> {
  final _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    Walkthrough.step.addListener(_reveal);
    WidgetsBinding.instance.addPostFrameCallback((_) => _reveal());
    (Walkthrough._targets[widget.step] ??= []).add(this);
  }

  void _reveal() {
    if (!widget.scrollIntoView || Walkthrough.step.value != widget.step || !mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        context,
        alignment: 0.5,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void didUpdateWidget(WalkTarget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Same widget, new step (e.g. the push notification): register again.
    if (oldWidget.step != widget.step) {
      Walkthrough._targets[oldWidget.step]?.remove(this);
      (Walkthrough._targets[widget.step] ??= []).add(this);
    }
  }

  @override
  void dispose() {
    Walkthrough.step.removeListener(_reveal);
    Walkthrough._targets[widget.step]?.remove(this);
    super.dispose();
  }

  Rect? rectIn(RenderBox overlay) {
    if (!mounted || !widget.enabled) return null;
    // Ignore targets on screens covered by another route.
    final route = ModalRoute.of(context);
    if (route != null && !route.isCurrent) return null;
    final box = _key.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return null;
    final topLeft = overlay.globalToLocal(box.localToGlobal(Offset.zero));
    return topLeft & box.size;
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerUp: (_) {
        // v2+: only Next's pretend tap counts; the user can't tap the target.
        if (Walkthrough.v2 && !Walkthrough.simulatingTap) return;
        if (widget.enabled && widget.completeOnTap) {
          Walkthrough.complete(widget.step);
        }
      },
      child: KeyedSubtree(key: _key, child: widget.child),
    );
  }
}

/// v2 history: a step and the screens/data before its action.
class _Snapshot {
  const _Snapshot(this.step, this.pages, this.requested);

  final WalkStep step;
  final List<Route<dynamic>> pages;
  final Set<String> requested;
}

/// Keeps the navigator's routes in order (pages and popups).
class _PageObserver extends NavigatorObserver {
  final _routes = <Route<dynamic>>[];

  List<Route<dynamic>> get pages => _routes.whereType<PageRoute>().toList();

  bool get hasPopup => _routes.any((r) => r is PopupRoute);

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) => _routes.add(route);

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) => _routes.remove(route);

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) => _routes.remove(route);

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final i = oldRoute == null ? -1 : _routes.indexOf(oldRoute);
    if (newRoute == null) return;
    if (i >= 0) {
      _routes[i] = newRoute;
    } else {
      _routes.add(newRoute);
    }
  }
}

/// Marks a popup (bottom sheet) so the v2 tooltip can sit above it.
class WalkPopup extends StatefulWidget {
  const WalkPopup({super.key, required this.child});

  final Widget child;

  @override
  State<WalkPopup> createState() => WalkPopupState();
}

class WalkPopupState extends State<WalkPopup> {
  final _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    Walkthrough._popups.add(this);
  }

  @override
  void dispose() {
    Walkthrough._popups.remove(this);
    super.dispose();
  }

  Rect? rectIn(RenderBox overlay) {
    if (!mounted) return null;
    final box = _key.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached || !box.hasSize) return null;
    return overlay.globalToLocal(box.localToGlobal(Offset.zero)) & box.size;
  }

  @override
  Widget build(BuildContext context) => KeyedSubtree(key: _key, child: widget.child);
}
