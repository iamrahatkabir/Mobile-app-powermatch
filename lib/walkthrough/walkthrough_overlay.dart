import 'dart:ui' show ImageFilter;

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../app_routes.dart';
import '../components/pm_icon.dart';
import '../components/pm_pill_button.dart';
import '../data/mock/offer_mock.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'walkthrough.dart';

/// Draws the guided tutorial over the app: dims everything except the element to
/// tap, blocks taps elsewhere, shows the hint card and the fake push notification.
class WalkthroughOverlay extends StatefulWidget {
  const WalkthroughOverlay({super.key, required this.child});

  final Widget child;

  @override
  State<WalkthroughOverlay> createState() => _WalkthroughOverlayState();
}

class _WalkthroughOverlayState extends State<WalkthroughOverlay> with TickerProviderStateMixin {
  final _stackKey = GlobalKey();
  final _contentKey = GlobalKey();
  late final Ticker _ticker = createTicker((_) => _track());
  Rect? _hole;

  @override
  void initState() {
    super.initState();
    Walkthrough.step.addListener(_onStep);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // v4: load the guide character's poses up front so they don't flicker in.
    for (final pose in _GuideCharacter.poses) {
      precacheImage(AssetImage(_GuideCharacter.asset(pose)), context);
    }
  }

  @override
  void dispose() {
    Walkthrough.step.removeListener(_onStep);
    _ticker.dispose();
    super.dispose();
  }

  void _onStep() {
    final active = Walkthrough.isActive;
    if (active && !_ticker.isActive) {
      _ticker.start();
    } else if (!active && _ticker.isActive) {
      _ticker.stop();
    }
    setState(() => _hole = null);
  }

  /// Follows the target every frame (screens animate, sheets slide in).
  void _track() {
    final box = _stackKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final rect = Walkthrough.targetRect(box);
    if (rect != _hole) setState(() => _hole = rect);
  }

  @override
  Widget build(BuildContext context) {
    final step = Walkthrough.step.value;
    final hole = _hole?.inflate(6);
    // v2–v4: no overlay at all (v1 and v5 dim).
    final dim =
        (!Walkthrough.v2 || Walkthrough.v5) &&
        (step == WalkStep.welcome || (hole != null && !step!.onPopup));
    return Stack(
      key: _stackKey,
      children: [
        KeyedSubtree(key: _contentKey, child: widget.child),
        if (step != null) ...[
          Positioned.fill(
            child: _TapBlocker(
              // Only the indicated target can be tapped (v2: or Next on the tooltip);
              // scrolling works everywhere.
              hole: hole,
              content: _contentKey,
              child: AnimatedOpacity(
                opacity: dim ? 1 : 0,
                duration: const Duration(milliseconds: 200),
                child: CustomPaint(painter: _SpotlightPainter(hole: hole)),
              ),
            ),
          ),
          // No dim (popup steps, or v2): still ring the target so it's clear where.
          if (hole != null && (step.onPopup || (Walkthrough.v2 && !Walkthrough.v5)))
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(painter: _SpotlightPainter(hole: hole, dim: false)),
              ),
            ),
          Positioned.fill(
            child: Material(
              type: MaterialType.transparency,
              child: LayoutBuilder(builder: (context, box) => _cards(step, hole, box.biggest)),
            ),
          ),
        ],
      ],
    );
  }

  Widget _cards(WalkStep step, Rect? hole, Size size) {
    final top = MediaQuery.paddingOf(context).top;
    return Stack(
      children: [
        // Fake push notification from the top of the screen.
        AnimatedPositioned(
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOutBack,
          left: 8,
          right: 8,
          top: step.isPush ? top + 8 : -140,
          child: _OnlySimulatedTaps(
            child: WalkTarget(
              step: step.isPush ? step : WalkStep.openNotification,
              child: _PushNotification(invite: step == WalkStep.openInvite),
            ),
          ),
        ),
        if (Walkthrough.v2)
          ..._tipV2(step, hole, size)
        else if (step == WalkStep.welcome)
          const Center(
            child: Padding(padding: EdgeInsets.all(16), child: _WelcomeCard()),
          )
        else if (step.isWait)
          Positioned(left: 16, right: 16, bottom: 32, child: _WaitingCard(step: step))
        else if (hole != null)
          _placeHint(step, hole, size),
      ],
    );
  }

  /// v2: colorful welcome card, or the tooltip next to the target (bottom when
  /// there's no single target to point at).
  List<Widget> _tipV2(WalkStep step, Rect? hole, Size size) {
    if (step == WalkStep.welcome) {
      return const [
        Center(
          child: Padding(padding: EdgeInsets.all(16), child: _WelcomeCardV2()),
        ),
      ];
    }
    final bottom = 16 + MediaQuery.paddingOf(context).bottom;
    if (Walkthrough.v4) return [_patrick(step, hole, size, bottom)];
    if (step.isWait) {
      return [
        Positioned(
          left: 16,
          right: 16,
          bottom: bottom,
          child: _TipCard(key: ValueKey(step), step: step, onNext: _next),
        ),
      ];
    }
    if (hole == null) return const [];
    // Safety: target scrolled off-screen → keep the tooltip visible at the bottom.
    if (!(Offset.zero & size).overlaps(hole)) {
      return [
        Positioned(
          left: 16,
          right: 16,
          bottom: bottom,
          child: _TipCard(key: ValueKey(step), step: step, onNext: _next),
        ),
      ];
    }
    // Popups with details to read: tooltip above the popup, not over it.
    if (step.tipAbovePopup) {
      final box = _stackKey.currentContext?.findRenderObject() as RenderBox?;
      final popup = box == null ? null : Walkthrough.popupRect(box);
      if (popup != null) {
        return [
          Positioned(
            left: 16,
            right: 16,
            bottom: size.height - popup.top + 12,
            child: _TipCard(key: ValueKey(step), step: step, onNext: _next),
          ),
        ];
      }
    }
    // Otherwise the tooltip sits next to its target with an arrow (chat invite:
    // below the card, so the company's message stays readable).
    final below =
        step.onPopup || step == WalkStep.openChatInvite || hole.center.dy < size.height / 2;
    // Arrow under the target's centre, kept off the rounded corners.
    final arrowX = (hole.center.dx - 16).clamp(24.0, size.width - 32 - 24);
    return [
      Positioned(
        left: 16,
        right: 16,
        top: below ? hole.bottom + 6 : null,
        bottom: below ? null : size.height - hole.top + 6,
        child: _TipCard(
          key: ValueKey(step),
          step: step,
          arrowX: arrowX,
          arrowUp: below,
          onNext: _next,
        ),
      ),
    ];
  }

  /// v4: Patrick peeks in from the left with his speech bubble. It sits at the
  /// bottom when the target is high, above the target when it's low, and above
  /// popups with details, so he never covers what he talks about.
  Widget _patrick(WalkStep step, Rect? hole, Size size, double screenBottom) {
    var bottom = screenBottom;
    var bust = _PatrickGuide.fullBust;
    final visible = hole != null && (Offset.zero & size).overlaps(hole);
    if (!step.isWait && visible) {
      final box = _stackKey.currentContext?.findRenderObject() as RenderBox?;
      final popup = step.tipAbovePopup && box != null ? Walkthrough.popupRect(box) : null;
      if (popup != null) {
        bottom = size.height - popup.top + 8;
      } else if (step.onPopup) {
        // Popup content sits above the button: stay below it, showing less of
        // Patrick when space is short so he never covers the button.
        final room = size.height - hole.bottom - 8 - screenBottom;
        bust = (room - _PatrickGuide.bubbleEstimate).clamp(110.0, _PatrickGuide.fullBust);
      } else if (hole.center.dy >= size.height / 2) {
        bottom = size.height - hole.top + 8;
      }
    }
    // No target yet (a screen still loading, the wheel still spinning):
    // Patrick waits out of sight and comes back with the next step.
    final hidden = !step.isWait && hole == null;
    return AnimatedPositioned(
      key: const ValueKey('patrick'),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      left: 0,
      right: 0,
      bottom: bottom,
      child: IgnorePointer(
        ignoring: hidden,
        child: AnimatedOpacity(
          opacity: hidden ? 0 : 1,
          duration: const Duration(milliseconds: 200),
          child: _PatrickGuide(step: step, bust: bust, onNext: _next),
        ),
      ),
    );
  }

  /// v2 Next: steps without a button move on; others tap the target for the user.
  void _next() {
    final step = Walkthrough.step.value;
    if (step == null) return;
    if (step == WalkStep.welcome || step.isWait) {
      Walkthrough.complete(step);
      return;
    }
    final box = _stackKey.currentContext?.findRenderObject() as RenderBox?;
    final hole = _hole;
    if (box == null || hole == null) return;
    // Target off-screen: bring it into view first (the tooltip follows it).
    if (!(Offset.zero & box.size).overlaps(hole)) {
      Walkthrough.revealTarget();
      return;
    }
    Walkthrough.tapAt(box.localToGlobal(hole.center));
  }

  /// Hint card below the target, or above it when the target is low on screen.
  Widget _placeHint(WalkStep step, Rect hole, Size size) {
    final below = step.onPopup || hole.center.dy < size.height / 2;
    final card = _HintCard(key: ValueKey(step), step: step);
    final topOfScreen = MediaQuery.paddingOf(context).top + 16;
    // Popups with details to read: hint above the popup, not over it.
    final box = _stackKey.currentContext?.findRenderObject() as RenderBox?;
    final popup = step.tipAbovePopup && box != null ? Walkthrough.popupRect(box) : null;
    if (popup != null) {
      return Positioned(left: 16, right: 16, bottom: size.height - popup.top + 12, child: card);
    }
    return Positioned(
      left: 16,
      right: 16,
      top: step.hintAtTop ? topOfScreen : (below ? hole.bottom + 12 : null),
      bottom: step.hintAtTop || below ? null : size.height - hole.top + 12,
      child: TweenAnimationBuilder<double>(
        key: ValueKey(step),
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        builder: (_, t, child) => Opacity(
          opacity: t,
          child: Transform.translate(offset: Offset(0, (below ? -8 : 8) * (1 - t)), child: child),
        ),
        child: card,
      ),
    );
  }
}

/// Lets the app underneath get every pointer (so pages scroll), but it swallows taps
/// (v1: except inside [hole]): on lift its own recognizer wins the gesture arena, so buttons
/// never fire. A drag (scroll) wins earlier and is not affected.
class _TapBlocker extends SingleChildRenderObjectWidget {
  const _TapBlocker({required this.hole, required this.content, super.child});

  final Rect? hole;
  final GlobalKey content;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderTapBlocker(hole, content);

  @override
  void updateRenderObject(BuildContext context, _RenderTapBlocker renderObject) =>
      renderObject.hole = hole;
}

class _RenderTapBlocker extends RenderProxyBox {
  _RenderTapBlocker(this.hole, this.content);

  Rect? hole;
  final GlobalKey content;
  final _eater = _TapEater();

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (!size.contains(position)) return false;
    if (Walkthrough.simulatingTap) return false;
    // v1 (no Next): the target is the way on. v2+: only Next / Back / X work.
    if (!Walkthrough.v2 && (hole?.contains(position) ?? false)) return false;
    // The app underneath first (scrollables, buttons), then us: our tap eater joins
    // the gesture arena after them.
    final app = content.currentContext?.findRenderObject() as RenderBox?;
    if (app != null && app.attached) app.hitTest(result, position: position);
    result.add(BoxHitTestEntry(this, position));
    return true;
  }

  @override
  void handleEvent(PointerEvent event, BoxHitTestEntry entry) {
    if (event is PointerDownEvent) _eater.addPointer(event);
  }

  @override
  void dispose() {
    _eater.dispose();
    super.dispose();
  }
}

/// v2+: the child only gets the pretend tap from Next, never the user's own taps.
class _OnlySimulatedTaps extends SingleChildRenderObjectWidget {
  const _OnlySimulatedTaps({super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderOnlySimulatedTaps();
}

class _RenderOnlySimulatedTaps extends RenderProxyBox {
  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (Walkthrough.v2 && !Walkthrough.simulatingTap) return false;
    return super.hitTest(result, position: position);
  }
}

/// Claims any pointer that lifts without having become a drag, so taps are lost.
class _TapEater extends OneSequenceGestureRecognizer {
  @override
  void addAllowedPointer(PointerDownEvent event) {
    super.addAllowedPointer(event);
    startTrackingPointer(event.pointer, event.transform);
  }

  @override
  void handleEvent(PointerEvent event) {
    if (event is PointerUpEvent) {
      resolve(GestureDisposition.accepted);
      stopTrackingPointer(event.pointer);
    } else if (event is PointerCancelEvent) {
      resolve(GestureDisposition.rejected);
      stopTrackingPointer(event.pointer);
    }
  }

  @override
  void didStopTrackingLastPointer(int pointer) {}

  @override
  String get debugDescription => 'walkthrough tap eater';
}

/// Dark backdrop with a rounded hole and a yellow ring around it (no blinking).
class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter({required this.hole, this.dim = true});

  final Rect? hole;

  /// False: only the ring around the hole, no dark backdrop.
  final bool dim;

  @override
  void paint(Canvas canvas, Size size) {
    final full = Path()..addRect(Offset.zero & size);
    final h = hole;
    if (h == null) {
      canvas.drawPath(full, Paint()..color = AppColors.black.withValues(alpha: 0.4));
      return;
    }
    final rrect = RRect.fromRectAndRadius(h, const Radius.circular(14));
    // Even-odd fill cuts the hole (reliable on web too).
    if (dim) {
      canvas.drawPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect(Offset.zero & size)
          ..addRRect(rrect),
        Paint()..color = AppColors.black.withValues(alpha: 0.4),
      );
    }
    canvas.drawRRect(
      rrect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = AppColors.primary600,
    );
  }

  @override
  bool shouldRepaint(_SpotlightPainter old) => old.hole != hole || old.dim != dim;
}

/// "Guided tutorial" label on the welcome card.
class _TutorialLabel extends StatelessWidget {
  const _TutorialLabel();

  @override
  Widget build(BuildContext context) {
    return Text(
      'Guided tutorial',
      style: AppTextStyles.bodySmallSemiBold.copyWith(color: AppColors.grey500),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.dropShadow24,
      ),
      child: child,
    );
  }
}

/// Hint text only (the welcome card explains the tutorial).
class _HintCard extends StatelessWidget {
  const _HintCard({super.key, required this.step});

  final WalkStep step;

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // First hint only: make clear none of this is real.
                if (step == WalkStep.openJob && !Walkthrough.v5) ...[
                  Text(
                    'This is a guided tutorial with sample data, not real jobs.',
                    style: AppTextStyles.bodySmallMedium.copyWith(color: AppColors.grey600),
                  ),
                  const SizedBox(height: 4),
                ],
                Text(
                  step.tipHint!,
                  style: AppTextStyles.bodyLargeSemiBold.copyWith(color: AppColors.grey900),
                ),
                if (step.tipNote != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    step.tipNote!,
                    style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          const _SkipButton(),
        ],
      ),
    );
  }
}

/// Close (X) = skip the tutorial and explore on your own.
class _SkipButton extends StatelessWidget {
  const _SkipButton();

  @override
  Widget build(BuildContext context) {
    // v3 (glass): soft grey circle behind the X.
    final circle = Walkthrough.v3;
    return ShadIconButton.ghost(
      width: 32,
      height: 32,
      padding: EdgeInsets.zero,
      backgroundColor: circle ? AppColors.black.withValues(alpha: 0.08) : null,
      hoverBackgroundColor: AppColors.black.withValues(alpha: circle ? 0.14 : 0.06),
      decoration: circle
          ? ShadDecoration(
              border: ShadBorder.all(radius: BorderRadius.circular(56)),
              disableSecondaryBorder: true,
            )
          : null,
      onPressed: Walkthrough.quit,
      icon: PmIcon(PmIcons.close, size: circle ? 18 : 20),
    );
  }
}

/// First card after login: explains the tutorial.
class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard();

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset('assets/images/brand/logomark_64.svg', width: 56, height: 56),
          const SizedBox(height: 16),
          const _TutorialLabel(),
          const SizedBox(height: 8),
          Text(
            'Welcome to PowerMatch!',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyXLargeSemiBold.copyWith(color: AppColors.grey900),
          ),
          const SizedBox(height: 8),
          Text(
            'Everything you’ll see here is sample data. '
            'Let’s take a quick tour: find a job, get hired and spend your rewards.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600),
          ),
          const SizedBox(height: 20),
          PmPillButton(
            label: 'Start tutorial',
            onPressed: () => Walkthrough.complete(WalkStep.welcome),
          ),
        ],
      ),
    );
  }
}

class _WaitingCard extends StatelessWidget {
  const _WaitingCard({required this.step});

  final WalkStep step;

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.warning500),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.tipHint!,
                  style: AppTextStyles.bodyMediumSemiBold.copyWith(color: AppColors.grey900),
                ),
                const SizedBox(height: 2),
                // Real replies take longer than in the tutorial.
                Text(
                  step.tipNote!,
                  style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const _SkipButton(),
        ],
      ),
    );
  }
}

/// Phone-style push notification; tapping it opens Notifications.
class _PushNotification extends StatelessWidget {
  const _PushNotification({required this.invite});

  /// Interview invitation (true) or job offer (false).
  final bool invite;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => appNavigatorKey.currentState?.pushNamed(AppRoutes.notifications),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: AppShadows.dropShadow24,
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SvgPicture.asset('assets/images/brand/logomark_64.svg', width: 40, height: 40),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'PowerMatch',
                          style: AppTextStyles.bodySmallMedium.copyWith(color: AppColors.grey500),
                        ),
                      ),
                      Text(
                        'now',
                        style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey400),
                      ),
                    ],
                  ),
                  Text(
                    invite ? 'You’ve got an interview invitation!' : 'You’ve got a job offer!',
                    style: AppTextStyles.bodyMediumSemiBold.copyWith(color: AppColors.grey900),
                  ),
                  Text(
                    invite
                        ? '${OfferMock.companyName} invited you to a phone call interview.'
                        : '${OfferMock.companyName} sent you an offer for Carpenter.',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// v2 tooltip: yellow gradient card with an arrow to the target, the hint,
/// close (skip the tutorial), Back and Next.
class _TipCard extends StatelessWidget {
  const _TipCard({
    super.key,
    required this.step,
    required this.onNext,
    this.arrowX,
    this.arrowUp = true,
  });

  final WalkStep step;
  final VoidCallback onNext;

  /// Arrow's left edge inside the card; null = no arrow.
  final double? arrowX;
  final bool arrowUp;

  static const _arrow = Size(20, 10);

  @override
  Widget build(BuildContext context) {
    final glass = Walkthrough.v3;
    final card = Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 12, 16),
      decoration: glass
          ? null
          : BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.primary400, AppColors.primary600],
              ),
              boxShadow: AppShadows.dropShadow24,
            ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 2, left: 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // First tooltip only: make clear none of this is real.
                            if (step == WalkStep.openJob && !Walkthrough.v5) ...[
                              Text(
                                'This is a guided tutorial with sample data, not real jobs.',
                                style: AppTextStyles.bodySmallMedium.copyWith(
                                  color: AppColors.grey700,
                                ),
                              ),
                              const SizedBox(height: 4),
                            ],
                            Text(
                              step.tipHint!,
                              style: AppTextStyles.bodyLargeSemiBold.copyWith(
                                color: AppColors.grey900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const _SkipButton(),
                  ],
                ),
                if (step.tipNote != null) ...[
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.only(right: 40),
                    child: Text(
                      step.tipNote!,
                      style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey800),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    if (Walkthrough.canGoBack)
                      _TipButton(label: 'Back', dark: false, onPressed: Walkthrough.back),
                    const Spacer(),
                    _TipButton(label: 'Next', dark: true, onPressed: onNext),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
    final x = arrowX;
    final content = glass
        ? _GlassBubble(arrowX: x, arrowUp: arrowUp, child: card)
        : x == null
        ? card
        : Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (arrowUp) _arrowAt(x, up: true),
              card,
              if (!arrowUp) _arrowAt(x, up: false),
            ],
          );
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      builder: (_, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, (arrowUp ? -8 : 8) * (1 - t)), child: child),
      ),
      child: content,
    );
  }

  Widget _arrowAt(double x, {required bool up}) => Padding(
    padding: EdgeInsets.only(left: x),
    child: CustomPaint(
      size: _arrow,
      painter: _ArrowPainter(up: up, color: up ? AppColors.primary400 : AppColors.primary600),
    ),
  );
}

/// v4: Patrick (upper body, peeking in from the left) and his glass speech bubble
/// with his own lines, Back / Next and X. Slides in once, then stays and changes
/// pose and words with each step.
class _PatrickGuide extends StatefulWidget {
  const _PatrickGuide({required this.step, required this.bust, required this.onNext});

  final WalkStep step;
  final VoidCallback onNext;

  /// How much of Patrick shows above the bubble (less where space is short).
  final double bust;
  static const fullBust = 190.0;

  /// Rough bubble height, to work out how much of Patrick fits.
  static const bubbleEstimate = 150.0;

  @override
  State<_PatrickGuide> createState() => _PatrickGuideState();
}

class _PatrickGuideState extends State<_PatrickGuide> with SingleTickerProviderStateMixin {
  late final _enter = AnimationController(vsync: this, duration: const Duration(milliseconds: 700))
    ..forward();

  @override
  void dispose() {
    _enter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final step = widget.step;
    return AnimatedBuilder(
      animation: _enter,
      builder: (_, child) {
        final t = Curves.easeOutBack.transform(_enter.value);
        return Transform.translate(
          offset: Offset(-320 * (1 - t), 0),
          child: Opacity(opacity: _enter.value.clamp(0, 1), child: child),
        );
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Patrick stands behind the bubble; only his upper body shows.
          Positioned(
            left: 0,
            top: 0,
            child: IgnorePointer(
              child: _GuideCharacter(pose: step.characterPose, bust: widget.bust),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16, widget.bust - 22, 16, 0),
            child: _GlassBubble(
              arrowX: 70,
              arrowUp: true,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 12, 16),
                child: AnimatedSize(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  alignment: Alignment.topCenter,
                  child: _PatrickSays(step: step, onNext: widget.onNext),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Patrick's name, his line for this step, and the Back / Next / X controls.
class _PatrickSays extends StatelessWidget {
  const _PatrickSays({required this.step, required this.onNext});

  final WalkStep step;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Patrick's line, with X (skip) on the right.
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  layoutBuilder: (current, previous) =>
                      Stack(alignment: Alignment.topLeft, children: [...previous, ?current]),
                  child: Column(
                    key: ValueKey(step),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // First step only: make clear none of this is real.
                      if (step == WalkStep.openJob && !Walkthrough.v5) ...[
                        Text(
                          'This is a guided tutorial with sample data, not real jobs.',
                          style: AppTextStyles.bodySmallMedium.copyWith(color: AppColors.grey700),
                        ),
                        const SizedBox(height: 4),
                      ],
                      Text(
                        step.patrickSays,
                        style: AppTextStyles.bodyLargeSemiBold.copyWith(color: AppColors.grey900),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            const _SkipButton(),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            if (Walkthrough.canGoBack)
              _TipButton(label: 'Back', dark: false, onPressed: Walkthrough.back),
            const Spacer(),
            _TipButton(label: 'Next', dark: true, onPressed: onNext),
          ],
        ),
      ],
    );
  }
}

/// Patrick's upper body: pops into each new pose, then floats gently.
class _GuideCharacter extends StatefulWidget {
  const _GuideCharacter({required this.pose, required this.bust});

  final String pose;
  final double bust;

  static const poses = [
    'welcome',
    'like',
    'waiting',
    'notification',
    'explain',
    'phone-call',
    'contract',
    'hired',
    'rewards',
    'shop',
  ];
  static String asset(String pose) => 'assets/images/character/app/$pose.png';

  /// Full image height; the bottom is cut off so only the upper body shows.
  static const _imageHeight = 320.0;

  @override
  State<_GuideCharacter> createState() => _GuideCharacterState();
}

class _GuideCharacterState extends State<_GuideCharacter> with TickerProviderStateMixin {
  late final _float = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))
    ..repeat(reverse: true);
  late final _pop = AnimationController(vsync: this, duration: const Duration(milliseconds: 550))
    ..forward();

  @override
  void didUpdateWidget(_GuideCharacter old) {
    super.didUpdateWidget(old);
    if (old.pose != widget.pose) _pop.forward(from: 0);
  }

  @override
  void dispose() {
    _float.dispose();
    _pop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final image = ClipRect(
      child: Align(
        alignment: Alignment.topCenter,
        heightFactor: widget.bust / _GuideCharacter._imageHeight,
        child: Image.asset(
          _GuideCharacter.asset(widget.pose),
          height: _GuideCharacter._imageHeight,
          fit: BoxFit.contain,
          gaplessPlayback: true,
        ),
      ),
    );
    return AnimatedBuilder(
      animation: Listenable.merge([_float, _pop]),
      builder: (_, child) {
        final pop = Curves.elasticOut.transform(_pop.value);
        final bob = Curves.easeInOut.transform(_float.value) * -5;
        return Transform.translate(
          offset: Offset(0, bob + (1 - pop) * 24),
          child: Transform.scale(
            scale: 0.85 + 0.15 * pop,
            alignment: Alignment.bottomCenter,
            child: child,
          ),
        );
      },
      child: image,
    );
  }
}

/// v3 tooltip: frosted glass bubble (blurred, see-through white) with its arrow
/// as part of the same shape.
class _GlassBubble extends StatelessWidget {
  const _GlassBubble({required this.arrowX, required this.arrowUp, required this.child});

  final double? arrowX;
  final bool arrowUp;
  final Widget child;

  static const arrow = Size(24, 12);

  /// Backdrop: strong blur plus a bit more color, like real frosted glass.
  static final _backdrop = ImageFilter.compose(
    outer: const ColorFilter.matrix(<double>[
      // Saturation ×1.6 (Rec. 709 weights).
      1.4724, -0.4291, -0.0433, 0, 0, //
      -0.1276, 1.1709, -0.0433, 0, 0, //
      -0.1276, -0.4291, 1.6567, 0, 0, //
      0, 0, 0, 1, 0, //
    ]),
    inner: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
  );

  @override
  Widget build(BuildContext context) {
    final shape = _BubbleShape(arrowX: arrowX, arrowUp: arrowUp);
    final pad = arrowX == null ? 0.0 : arrow.height;
    return DecoratedBox(
      // Soft drop shadow only (the glass edge is painted on top, below).
      decoration: ShapeDecoration(
        shape: _BubbleShape(arrowX: arrowX, arrowUp: arrowUp, edge: false),
        shadows: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.12),
            blurRadius: 40,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipPath(
        clipper: ShapeBorderClipper(shape: shape),
        child: BackdropFilter(
          filter: _backdrop,
          child: DecoratedBox(
            // Milky see-through body: lighter at the top-left, a touch greyer below.
            decoration: ShapeDecoration(
              shape: shape,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.white.withValues(alpha: 0.72),
                  AppColors.grey100.withValues(alpha: 0.5),
                ],
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                top: (arrowUp ? pad : 0) + 4,
                bottom: (arrowUp ? 0 : pad) + 4,
                left: 4,
                right: 4,
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Rounded card plus arrow. [edge]: glass rim (inner glow + light-catching stroke).
class _BubbleShape extends ShapeBorder {
  const _BubbleShape({required this.arrowX, required this.arrowUp, this.edge = true});

  final double? arrowX;
  final bool arrowUp;
  final bool edge;

  static const _radius = 32.0;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) => getOuterPath(rect);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final a = _GlassBubble.arrow;
    final x = arrowX;
    final body = x == null
        ? rect
        : arrowUp
        ? Rect.fromLTRB(rect.left, rect.top + a.height, rect.right, rect.bottom)
        : Rect.fromLTRB(rect.left, rect.top, rect.right, rect.bottom - a.height);
    final path = Path()..addRRect(RRect.fromRectAndRadius(body, const Radius.circular(_radius)));
    if (x == null) return path;
    final left = rect.left + x - 2;
    final tri = Path();
    if (arrowUp) {
      tri
        ..moveTo(left, body.top + 1)
        ..lineTo(left + a.width / 2, rect.top)
        ..lineTo(left + a.width, body.top + 1);
    } else {
      tri
        ..moveTo(left, body.bottom - 1)
        ..lineTo(left + a.width / 2, rect.bottom)
        ..lineTo(left + a.width, body.bottom - 1);
    }
    return Path.combine(PathOperation.union, path, tri..close());
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (!edge) return;
    final path = getOuterPath(rect);
    // Faint dark outline so the glass still reads on white screens.
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = AppColors.black.withValues(alpha: 0.06),
    );
    // Inner glow along the rim, like light inside thick glass.
    canvas
      ..save()
      ..clipPath(path)
      ..drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 12
          ..color = AppColors.white.withValues(alpha: 0.7)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      )
      ..restore();
    // Bright rim catching the light top-left, fading to the bottom-right.
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.white,
            AppColors.white.withValues(alpha: 0.25),
            AppColors.white.withValues(alpha: 0.8),
          ],
        ).createShader(rect),
    );
  }

  @override
  ShapeBorder scale(double t) => this;
}

class _ArrowPainter extends CustomPainter {
  const _ArrowPainter({required this.up, required this.color});

  final bool up;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = up
        ? (Path()
            ..moveTo(0, size.height)
            ..lineTo(size.width / 2, 0)
            ..lineTo(size.width, size.height))
        : (Path()
            ..moveTo(0, 0)
            ..lineTo(size.width / 2, size.height)
            ..lineTo(size.width, 0));
    canvas.drawPath(path..close(), Paint()..color = color);
  }

  @override
  bool shouldRepaint(_ArrowPainter old) => old.up != up || old.color != color;
}

/// v2 tooltip / welcome pill: dark (main action) or soft (Back, Skip).
class _TipButton extends StatelessWidget {
  const _TipButton({
    required this.label,
    required this.dark,
    required this.onPressed,
    this.fullWidth = false,
  });

  final String label;
  final bool dark;
  final VoidCallback onPressed;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final soft = AppColors.black.withValues(alpha: 0.08);
    final softPressed = AppColors.black.withValues(alpha: 0.14);
    return ShadButton(
      width: fullWidth ? double.infinity : null,
      height: fullWidth ? 48 : 40,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      backgroundColor: dark ? AppColors.grey900 : soft,
      hoverBackgroundColor: dark ? AppColors.grey800 : softPressed,
      pressedBackgroundColor: dark ? AppColors.grey800 : softPressed,
      decoration: ShadDecoration(
        border: ShadBorder.all(radius: BorderRadius.circular(56)),
        disableSecondaryBorder: true,
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: AppTextStyles.bodyMediumMedium.copyWith(
          color: dark ? AppColors.white : AppColors.grey900,
        ),
      ),
    );
  }
}

/// v2 welcome: yellow gradient card.
class _WelcomeCardV2 extends StatelessWidget {
  const _WelcomeCardV2();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primary400, AppColors.primary600],
        ),
        boxShadow: AppShadows.dropShadow24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: AppShadows.dropShadow24,
            ),
            child: SvgPicture.asset('assets/images/brand/logomark_64.svg', width: 48, height: 48),
          ),
          const SizedBox(height: 20),
          Text(
            'Guided tutorial',
            style: AppTextStyles.bodySmallSemiBold.copyWith(color: AppColors.grey700),
          ),
          const SizedBox(height: 6),
          Text(
            'Welcome to PowerMatch!',
            textAlign: TextAlign.center,
            style: AppTextStyles.headingH4Bold.copyWith(color: AppColors.grey900),
          ),
          const SizedBox(height: 8),
          Text(
            'Everything you’ll see here is sample data. '
            'Let’s take a quick tour: find a job, get hired and spend your rewards.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey800),
          ),
          const SizedBox(height: 24),
          _TipButton(
            label: 'Start tutorial',
            dark: true,
            fullWidth: true,
            onPressed: () => Walkthrough.complete(WalkStep.welcome),
          ),
        ],
      ),
    );
  }
}
