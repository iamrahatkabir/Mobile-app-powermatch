import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Shakes [child] a little sideways, pauses, and repeats, to draw attention to it.
/// Stays still when the phone's "reduce motion" setting is on.
class AttentionShake extends StatefulWidget {
  const AttentionShake({super.key, required this.child});

  final Widget child;

  @override
  State<AttentionShake> createState() => _AttentionShakeState();
}

class _AttentionShakeState extends State<AttentionShake> with SingleTickerProviderStateMixin {
  static const _cycle = Duration(milliseconds: 2800);
  static const _distance = 6.0; // px to each side

  /// Part of the cycle with the shake; the rest is the pause.
  static const _shake = Interval(0.35, 0.6);

  late final _controller = AnimationController(vsync: this, duration: _cycle);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.reset();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _shake.transform(_controller.value);
        // Three swings that fade out.
        final dx = math.sin(t * math.pi * 6) * _distance * (1 - t);
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
      child: widget.child,
    );
  }
}
