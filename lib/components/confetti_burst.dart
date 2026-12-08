import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Sparkles that fall once from the top of the screen to the bottom (~2s), then disappear.
/// Colours from the Figma confetti. Used on the reward popup and "You're all set".
class ConfettiBurst extends StatefulWidget {
  const ConfettiBurst({super.key, this.delay = Duration.zero});

  /// Wait before falling, e.g. until a screen has finished sliding in.
  final Duration delay;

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
  State<ConfettiBurst> createState() => _ConfettiBurstState();
}

class _ConfettiBurstState extends State<ConfettiBurst>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: ConfettiBurst.duration,
  );

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  late final _pieces = List.generate(ConfettiBurst.count, _Piece.random);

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
      color = ConfettiBurst.colors[i % ConfettiBurst.colors.length];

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
      final x =
          p.x * size.width +
          math.sin(local * 4 * math.pi + p.swayPhase) * p.sway;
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
            Rect.fromCenter(
              center: Offset.zero,
              width: p.size * 0.4,
              height: p.size,
            ),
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
