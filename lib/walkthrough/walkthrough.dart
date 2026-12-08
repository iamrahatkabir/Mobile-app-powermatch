import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../data/mock/jobs_mock.dart';
import '../prototype/prototype_states.dart';
import '../screens/auth/login_screen.dart';

/// Guided tutorial for an applicant's first login (sample data only, not skippable).
/// Flow: Jobs → job details (Request Interview) → push notification → offer →
/// offer steps 1–4 → reward → PowerShop purchase → "You're all set".
enum WalkStep {
  welcome(null),
  openJob('This job is a 96% match for you. Tap to open it.'),
  scrollDetails('Scroll down to see the full job details.'),
  requestInterview('Like it? Request an interview.'),
  waiting('Interview requested!'),
  openNotification('The company replied. Tap the notification.'),
  viewOffer('You got a job offer! Open it.'),
  viewDetails('See what the company is offering.'),
  acceptOffer('Looks good. Accept the offer.'),
  submitInfo('We filled in your info. Submit it.'),
  signContract('Your contract is ready. Sign it.'),
  startEarning('You’re hired! Tap Start Earning.'),
  goToPowerShop('You earned 1,000 PowerPoints. Let’s spend them!'),
  openGiftCard('Pick a gift card.'),
  purchase('Buy it with your PowerPoints.'),
  gotIt('Done! Your reward is on its way.');

  const WalkStep(this.hint);

  final String? hint;

  /// Reward popup has its own dark backdrop and its card sits above the button:
  /// no extra dim, hint goes below.
  bool get onPopup => this == goToPowerShop;

  /// The user scrolls the target (no tap): no dim, hint pinned to the bottom.
  bool get isScroll => this == scrollDetails;
}

/// Tutorial state. Screens wrap the element to tap in a [WalkTarget].
class Walkthrough {
  Walkthrough._();

  /// Current step; null when the tutorial isn't running.
  static final step = ValueNotifier<WalkStep?>(null);

  /// Set by the "Walkthrough" link: the next Sign In starts the tutorial.
  static bool armed = false;

  /// Version 2: same tutorial, no dark overlay; tooltips get a drop shadow.
  static bool v2 = false;

  static bool get isActive => step.value != null;

  static final _targets = <WalkStep, List<WalkTargetState>>{};
  static final _player = AudioPlayer();
  static Timer? _timer;

  /// Opens Login; signing in starts the tutorial ([version2]: no dark overlay).
  static void arm({bool version2 = false}) {
    stop();
    armed = true;
    v2 = version2;
    appNavigatorKey.currentState?.pushNamedAndRemoveUntil(
      AppRoutes.login,
      (_) => false,
      arguments: LoginScreen.prefilledArg,
    );
  }

  /// After Sign In: sample Jobs for You + welcome card.
  static void start() {
    armed = false;
    JobsMock.interviewRequested.value = {};
    currentJobsState.value = JobsState.matches;
    currentOfferState.value = OfferState.canAccept;
    step.value = WalkStep.welcome;
  }

  /// Leaves tutorial mode (e.g. the States switcher jumped elsewhere).
  static void stop() {
    _timer?.cancel();
    armed = false;
    step.value = null;
  }

  /// The user did [done]; move on if it was the current step.
  static void complete(WalkStep done) {
    if (step.value != done) return;
    if (done == WalkStep.gotIt) {
      step.value = null;
      // Let the sheet close first, then show the end screen.
      Future.delayed(const Duration(milliseconds: 350), () {
        appNavigatorKey.currentState?.pushNamedAndRemoveUntil(
          AppRoutes.allSet,
          (_) => false,
        );
      });
      return;
    }
    final next = WalkStep.values[done.index + 1];
    step.value = next;
    if (next == WalkStep.waiting) {
      // Long enough to read the "can take a few days" note.
      _timer = Timer(const Duration(milliseconds: 5000), () {
        if (step.value != WalkStep.waiting) return;
        step.value = WalkStep.openNotification;
        _player.play(AssetSource('sounds/notification.wav'));
      });
    }
  }

  /// Where the current step's target is, in [overlay]'s coordinates.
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
  });

  final WalkStep step;
  final Widget child;

  /// False while the element can't be used yet (e.g. a disabled button).
  final bool enabled;

  /// False for scroll areas: the screen calls [Walkthrough.complete] itself.
  final bool completeOnTap;

  @override
  State<WalkTarget> createState() => WalkTargetState();
}

class WalkTargetState extends State<WalkTarget> {
  final _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    (Walkthrough._targets[widget.step] ??= []).add(this);
  }

  @override
  void dispose() {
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
        if (widget.enabled && widget.completeOnTap) {
          Walkthrough.complete(widget.step);
        }
      },
      child: KeyedSubtree(key: _key, child: widget.child),
    );
  }
}
