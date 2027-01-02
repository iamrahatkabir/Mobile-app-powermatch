import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../app_routes.dart';
import '../../../components/confetti_burst.dart';
import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../data/mock/offer_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import '../../powershop/powershop_screen.dart';
import '../../../walkthrough/walkthrough.dart';

/// "Reward earned" popup over Job details (Offer Accepted) after Start Earning, and after a
/// step of the profile checklist.
/// Figma 24580:34401: 40% black backdrop, light rays, coin over a yellow/white card,
/// "Go to PowerShop" inside the card (not for the profile checklist), X below.
class RewardPopup extends StatelessWidget {
  const RewardPopup({super.key, required this.points, this.powerShopButton = true});

  /// PowerPoints earned.
  final int points;

  /// Shows "Go to PowerShop" in the card.
  final bool powerShopButton;

  /// Opens the popup with a short fade + pop-in.
  static Future<void> show(
    BuildContext context, {
    int points = OfferMock.rewardPoints,
    bool powerShopButton = true,
  }) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: AppColors.black.withValues(alpha: 0.4),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, _, _) => RewardPopup(points: points, powerShopButton: powerShopButton),
      transitionBuilder: (_, animation, _, child) {
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutBack);
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: Tween(begin: 0.8, end: 1.0).animate(curved), child: child),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Tapping anywhere except the button closes the popup.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.of(context).pop(),
      child: SizedBox.expand(
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Positioned.fill(child: _LightRays()),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _RewardCard(
                  points: points,
                  button: !powerShopButton
                      ? null
                      : WalkTarget(
                          step: WalkStep.goToPowerShop,
                          child: PmPillButton(
                            label: 'Go to PowerShop',
                            fullWidth: false,
                            // Tutorial v5: straight to the gift card (purchase sheet open).
                            onPressed: () => Navigator.of(context)
                              ..pop()
                              ..pushNamed(
                                AppRoutes.powerShop,
                                arguments: Walkthrough.isActive && Walkthrough.v5
                                    ? PowerShopScreen.productArg
                                    : null,
                              ),
                          ),
                        ),
                ),
                const SizedBox(height: 24),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.grey100,
                      shape: BoxShape.circle,
                    ),
                    child: const PmIcon(PmIcons.xClose, size: 20),
                  ),
                ),
              ],
            ),
            const Positioned.fill(child: IgnorePointer(child: ConfettiBurst())),
          ],
        ),
      ),
    );
  }
}

/// 200×241 card: yellow back + white front (arched tops), text, button, coin on top.
/// Without a button the card is shorter (185).
class _RewardCard extends StatelessWidget {
  const _RewardCard({required this.points, this.button});

  final int points;
  final Widget? button;

  static const _dir = 'assets/images/reward';

  @override
  Widget build(BuildContext context) {
    final button = this.button;
    return Container(
      width: 200,
      height: button == null ? 185 : 241,
      // Cuts the card shapes to the card height, with their 16px bottom corners.
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(AppRadius.lg)),
      ),
      child: Stack(
        children: [
          // Figma: 225px frames at top 10 / 16, shape starts 12.55% down.
          Positioned(
            top: 10 + 225 * 0.1255,
            left: 0,
            child: SvgPicture.asset('$_dir/card_yellow.svg', width: 200, height: 196.767),
          ),
          Positioned(
            top: 16 + 225 * 0.1255,
            left: 0,
            child: SvgPicture.asset('$_dir/card_white.svg', width: 200, height: 196.767),
          ),
          Positioned(
            top: 96,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(
                  'REWARD EARNED',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.grey800),
                ),
                Text(
                  '+$points PP',
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.headingH3.copyWith(color: AppColors.warning600),
                ),
                if (button != null) ...[const SizedBox(height: 16), button],
              ],
            ),
          ),
          // Coin, mirrored like Figma.
          Positioned(
            top: 0,
            left: 59,
            child: Transform.flip(
              flipX: true,
              child: Image.asset(
                'assets/images/spin/coin.png',
                width: 82,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Light rays ──────────────────────────────────────────────────────────────

/// Figma "sun shape" (24580:34285): 12 brand-yellow beams coming out from behind the
/// popup, solid near the centre and fading out, at 20% opacity. Made shiny in code:
/// the beams turn slowly and shimmer, with a soft glow behind the card.
class _LightRays extends StatefulWidget {
  const _LightRays();

  /// Time for the beams to make one full turn.
  static const cycle = Duration(seconds: 60);

  @override
  State<_LightRays> createState() => _LightRaysState();
}

class _LightRaysState extends State<_LightRays> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: _LightRays.cycle)..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(child: CustomPaint(painter: _RaysPainter(_controller)));
  }
}

class _RaysPainter extends CustomPainter {
  _RaysPainter(this.t) : super(repaint: t);

  final Animation<double> t;

  static const _rays = 12;

  /// Figma beam: 241px long, 73.8px wide at the end (at a 375px wide screen).
  static const _length = 241.0;
  static const _halfAngle = 0.1520; // atan(36.9 / 241)

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final scale = size.width / 375;
    final r = _length * scale * 1.15;
    final turn = t.value * 2 * math.pi;
    // Shimmer: 6 soft pulses per turn, from Figma's 20% up to 34%.
    final shimmer = 0.5 + 0.5 * math.sin(turn * 6);
    final alpha = 0.20 + 0.14 * shimmer;

    // Soft glow right behind the card.
    final glowR = 170 * scale;
    canvas.drawCircle(
      c,
      glowR,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.primary400.withValues(alpha: 0.30 + 0.10 * shimmer),
            AppColors.primary600.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: glowR)),
    );

    // Beams: #F8E965 at 80% up to 58% of the length, then fading to #FCF6BD at 0.
    final beams = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFF8E965).withValues(alpha: 0.8),
          const Color(0xFFF8E965).withValues(alpha: 0.8),
          const Color(0xFFFCF6BD).withValues(alpha: 0),
        ],
        stops: const [0, 0.585, 1],
      ).createShader(Rect.fromCircle(center: c, radius: r));
    final path = Path();
    for (var i = 0; i < _rays; i++) {
      final a = turn + i * 2 * math.pi / _rays;
      path
        ..moveTo(c.dx, c.dy)
        ..lineTo(c.dx + r * math.cos(a - _halfAngle), c.dy + r * math.sin(a - _halfAngle))
        ..lineTo(c.dx + r * math.cos(a + _halfAngle), c.dy + r * math.sin(a + _halfAngle))
        ..close();
    }
    canvas.saveLayer(Offset.zero & size, Paint()..color = Color.fromRGBO(0, 0, 0, alpha));
    canvas.drawPath(path, beams);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_RaysPainter old) => false;
}
