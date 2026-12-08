import 'dart:math' as math;

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../app_routes.dart';
import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../data/mock/offer_mock.dart';
import '../../../theme/app_colors.dart';

/// "Reward earned" popup over Job details (Offer Accepted) after Start Earning.
/// Figma 24538:75265: 40% black backdrop, sun rays, coin + card, "Go to PowerShop".
class RewardPopup extends StatelessWidget {
  const RewardPopup({super.key});

  /// Opens the popup with a short fade + pop-in.
  static Future<void> show(BuildContext context) {
    return showGeneralDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: AppColors.black.withValues(alpha: 0.4),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (_, _, _) => const RewardPopup(),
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
            // Popup centre sits 38px above screen centre; button 24px below the popup.
            Transform.translate(
              offset: const Offset(0, -2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const _RewardCard(),
                  const SizedBox(height: 24),
                  PmPillButton(
                    label: 'Go to PowerShop',
                    trailingIcon: PmIcons.arrowRight20,
                    fullWidth: false,
                    onPressed: () => Navigator.of(context)
                      ..pop()
                      ..pushNamed(AppRoutes.powerShop),
                  ),
                ],
              ),
            ),
            const Positioned.fill(child: IgnorePointer(child: _ConfettiBurst())),
          ],
        ),
      ),
    );
  }
}

/// Orange coin badge overlapping a white card.
class _RewardCard extends StatelessWidget {
  const _RewardCard();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      // Figma drop-shadow 0 12 10 rgba(16,24,40,0.06) on the whole popup.
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        boxShadow: [BoxShadow(color: Color(0x0F101828), offset: Offset(0, 12), blurRadius: 10)],
      ),
      child: SizedBox(
        width: 200,
        height: 88 - 48 + 149,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(
              top: 40,
              child: Container(
                width: 200,
                height: 149,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 16,
                      child: Column(
                        children: [
                          Text(
                            'REWARD EARNED',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.nunito(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              height: 1.4,
                              color: AppColors.warning600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '+ ${OfferMock.rewardPoints} PP',
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            style: GoogleFonts.nunito(
                              fontSize: 32,
                              fontWeight: FontWeight.w700,
                              height: 1.4,
                              color: AppColors.grey800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const _CoinBadge(),
          ],
        ),
      ),
    );
  }
}

/// Figma "tier-button": 88px circle, orange gradient, 4px white ring, 56px coin.
class _CoinBadge extends StatelessWidget {
  const _CoinBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      height: 88,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 4),
        gradient: const LinearGradient(
          // CSS 140.28° ≈ top-left → bottom-right.
          begin: Alignment(-0.64, -0.77),
          end: Alignment(0.64, 0.77),
          colors: [AppColors.warning600, Color(0xFFFFD561)],
          stops: [0.227, 0.675],
        ),
        boxShadow: const [
          BoxShadow(color: Color(0x4DDC6803), offset: Offset(0, 8.8), blurRadius: 8.8),
        ],
      ),
      child: SvgPicture.asset('assets/images/reward/powercoin_56.svg', width: 56, height: 56),
    );
  }
}

// ─── Light rays ──────────────────────────────────────────────────────────────

/// Soft brand-yellow sunburst drawn in code (no image): a glow plus two sets of
/// blurred rays turning in opposite directions while gently breathing.
class _LightRays extends StatefulWidget {
  const _LightRays();

  /// Time for the main rays to make one full turn.
  static const cycle = Duration(seconds: 40);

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

  @override
  void paint(Canvas canvas, Size size) {
    // Same centre as the Figma rays (popup sits around screen centre).
    final c = size.center(const Offset(0, -38));
    final r = size.longestSide * 0.6;
    final turn = t.value * 2 * math.pi;
    final breathe = 0.5 + 0.5 * math.sin(t.value * 2 * math.pi * 8); // 8 breaths per cycle

    // Warm glow behind the popup.
    canvas.drawCircle(
      c,
      r * 0.55,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.primary600.withValues(alpha: 0.45),
            AppColors.primary600.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: r * 0.55)),
    );

    // Wide main rays, clockwise.
    _drawRays(
      canvas,
      c,
      r,
      rotation: turn,
      halfWidth: 7 * math.pi / 180,
      color: AppColors.primary600,
      alpha: 0.30 + 0.10 * breathe,
      blur: 8,
    );
    // Thin rays in between, counter-clockwise and slower.
    _drawRays(
      canvas,
      c,
      r * 0.85,
      rotation: -turn * 0.6 + math.pi / _rays,
      halfWidth: 3 * math.pi / 180,
      color: AppColors.primary400,
      alpha: 0.35 - 0.10 * breathe,
      blur: 5,
    );
  }

  void _drawRays(
    Canvas canvas,
    Offset c,
    double r, {
    required double rotation,
    required double halfWidth,
    required Color color,
    required double alpha,
    required double blur,
  }) {
    final paint = Paint()
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur)
      ..shader = RadialGradient(
        colors: [
          color.withValues(alpha: alpha),
          color.withValues(alpha: alpha * 0.5),
          color.withValues(alpha: 0),
        ],
        stops: const [0, 0.45, 1],
      ).createShader(Rect.fromCircle(center: c, radius: r));
    final path = Path();
    for (var i = 0; i < _rays; i++) {
      final a = rotation + i * 2 * math.pi / _rays;
      path
        ..moveTo(c.dx, c.dy)
        ..lineTo(c.dx + r * math.cos(a - halfWidth), c.dy + r * math.sin(a - halfWidth))
        ..lineTo(c.dx + r * math.cos(a + halfWidth), c.dy + r * math.sin(a + halfWidth))
        ..close();
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_RaysPainter old) => false;
}

// ─── Confetti ────────────────────────────────────────────────────────────────

/// Sparkles that fall once from the top of the screen to the bottom (~2s), then disappear.
/// Colours from the Figma confetti.
class _ConfettiBurst extends StatefulWidget {
  const _ConfettiBurst();

  static const duration = Duration(milliseconds: 2200);
  static const count = 70;
  static const colors = [
    AppColors.fuchsia400,
    AppColors.blue400,
    AppColors.success400,
    AppColors.error400,
    AppColors.warning400,
  ];

  @override
  State<_ConfettiBurst> createState() => _ConfettiBurstState();
}

class _ConfettiBurstState extends State<_ConfettiBurst> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: _ConfettiBurst.duration)
    ..forward();
  late final _pieces = List.generate(_ConfettiBurst.count, _Piece.random);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _ConfettiPainter(_controller, _pieces));
  }
}

/// One confetti piece; all values are fractions so it fits any screen size.
class _Piece {
  _Piece.random(int i)
    : x = _rnd.nextDouble(),
      delay = _rnd.nextDouble() * 0.3,
      sway = 6 + _rnd.nextDouble() * 14,
      swayPhase = _rnd.nextDouble() * 2 * math.pi,
      spin = (_rnd.nextDouble() - 0.5) * 4 * math.pi,
      startAngle = _rnd.nextDouble() * math.pi,
      round = i % 4 == 0,
      size = 6 + _rnd.nextDouble() * 4,
      color = _ConfettiBurst.colors[i % _ConfettiBurst.colors.length];

  static final _rnd = math.Random();

  final double x;
  final double delay;
  final double sway;
  final double swayPhase;
  final double spin;
  final double startAngle;
  final bool round;
  final double size;
  final Color color;
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.t, this.pieces) : super(repaint: t);

  final Animation<double> t;
  final List<_Piece> pieces;

  @override
  void paint(Canvas canvas, Size size) {
    if (t.isCompleted) return;
    for (final p in pieces) {
      final local = ((t.value - p.delay) / (1 - p.delay)).clamp(0.0, 1.0);
      if (local <= 0) continue;
      final fall = Curves.easeIn.transform(local); // speeds up like gravity
      final y = -20 + (size.height + 40) * fall;
      final x = p.x * size.width + math.sin(local * 4 * math.pi + p.swayPhase) * p.sway;
      final paint = Paint()..color = p.color;
      canvas
        ..save()
        ..translate(x, y)
        ..rotate(p.startAngle + p.spin * local);
      if (p.round) {
        canvas.drawCircle(Offset.zero, p.size / 2.5, paint);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: p.size * 0.4, height: p.size),
            const Radius.circular(1),
          ),
          paint,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => false;
}
