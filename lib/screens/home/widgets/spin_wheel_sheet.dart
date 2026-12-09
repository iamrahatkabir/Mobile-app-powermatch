import 'dart:math' as math;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../components/confetti_burst.dart';
import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../components/spin_wheel.dart';
import '../../../data/mock/spin_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import '../../../walkthrough/walkthrough.dart';

enum _SpinPhase { ready, spinning, won }

/// Weekly spin popup — from Home "Spin now" (Figma section 24572:1865):
/// ready (24572:2198) → spinning (24572:2422) → You won! (24572:2646).
class SpinWheelSheet extends StatefulWidget {
  const SpinWheelSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      // Guided tutorial: don't let a scroll drag the sheet closed.
      enableDrag: !Walkthrough.isActive,
      backgroundColor: AppColors.white,
      barrierColor: AppColors.black.withValues(alpha: 0.4),
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => const WalkPopup(child: SpinWheelSheet()),
    );
  }

  @override
  State<SpinWheelSheet> createState() => _SpinWheelSheetState();
}

class _SpinWheelSheetState extends State<SpinWheelSheet>
    with SingleTickerProviderStateMixin {
  late final _spin = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 4500),
  );
  late final _curve = CurvedAnimation(
    parent: _spin,
    curve: Curves.easeOutCubic,
  );
  var _phase = _SpinPhase.ready;
  var _target = 0.0;

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  Future<void> _startSpin() async {
    if (_phase != _SpinPhase.ready) return;
    // 6 full turns, then stop with the "50 PP" segment under the pin
    // (a little off-centre so it feels natural).
    final jitter = (math.Random().nextDouble() - 0.5) * 24;
    _target =
        6 * 2 * math.pi -
        (SpinWheel.fiftyPointsCenterDegrees + jitter) * math.pi / 180;
    setState(() => _phase = _SpinPhase.spinning);
    await _spin.forward(from: 0);
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (mounted) setState(() => _phase = _SpinPhase.won);
  }

  @override
  Widget build(BuildContext context) {
    final won = _phase == _SpinPhase.won;
    return Stack(
      children: [
        // Light rays behind the content: 375×380 at the top, 30% opacity.
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          height: 380,
          child: Opacity(
            opacity: 0.3,
            child: Image.asset(
              'assets/images/spin/rays.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.md,
              48,
              AppSpacing.md,
              AppSpacing.lg + MediaQuery.paddingOf(context).bottom,
            ),
            child: won ? _wonContent() : _wheelContent(),
          ),
        ),
        // "You won!": sparkles fall once from the top to the bottom of the popup.
        if (won)
          const Positioned.fill(child: IgnorePointer(child: ConfettiBurst())),
        Positioned(
          top: AppSpacing.md,
          right: AppSpacing.md,
          child: GestureDetector(
            onTap: Navigator.of(context).pop,
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: const BoxDecoration(
                color: AppColors.grey100,
                shape: BoxShape.circle,
              ),
              child: const PmIcon(PmIcons.xClose, size: 20),
            ),
          ),
        ),
      ],
    );
  }

  Widget _wheelContent() {
    final ready = _phase == _SpinPhase.ready;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        DecoratedBox(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Color(0x1F101828),
                offset: Offset(0, 12),
                blurRadius: 12,
              ),
            ],
          ),
          child: AnimatedBuilder(
            animation: _curve,
            builder: (_, _) => SpinWheel(
              size: 280,
              prize: true,
              rotation: _target * _curve.value,
              onSpin: _startSpin,
            ),
          ),
        ),
        const SizedBox(height: 20 + AppSpacing.md),
        Text(
          '✦ This week’s free spin',
          textAlign: TextAlign.center,
          style: AppTextStyles.headingH5.copyWith(color: AppColors.grey800),
        ),
        const SizedBox(height: AppSpacing.xs),
        SizedBox(
          width: 300,
          child: Text(
            'Land a segment to win bonus PowerPoints. One free spin, every week.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMediumRegular.copyWith(
              color: AppColors.grey600,
            ),
          ),
        ),
        const SizedBox(height: 20),
        WalkTarget(
          step: WalkStep.spinNow,
          enabled: ready,
          child: PmPillButton(
            label: ready ? 'Spin now' : 'Spinning...',
            onPressed: ready ? _startSpin : null,
          ),
        ),
      ],
    );
  }

  Widget _wonContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Coin in the orange gradient circle (Figma "tier-button" 100px).
        Container(
          width: 100,
          height: 100,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.white, width: 4),
            gradient: const LinearGradient(
              begin: Alignment(-0.64, -0.77),
              end: Alignment(0.64, 0.77),
              colors: [Color(0xFFDC6803), Color(0xFFFFD561)],
              stops: [0.227, 0.675],
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x4DDC6803),
                offset: Offset(0, 10),
                blurRadius: 10,
              ),
            ],
          ),
          child: SvgPicture.asset(
            'assets/images/spin/powercoin_60.svg',
            width: 60,
            height: 60,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'You won!',
          style: AppTextStyles.headingH4Bold.copyWith(color: AppColors.grey900),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '+${SpinMock.prizePoints}',
                style: AppTextStyles.headingH4Bold.copyWith(
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                  color: AppColors.warning500,
                ),
              ),
              TextSpan(
                text: ' PP',
                style: AppTextStyles.headingH4.copyWith(
                  color: AppColors.grey900,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'PowerPoints added to your reward',
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMediumRegular.copyWith(
            color: AppColors.grey600,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          decoration: BoxDecoration(
            color: AppColors.grey25,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.grey100),
          ),
          child: Column(
            children: [
              _BalanceRow(
                label: 'Previous balance',
                value: SpinMock.format(SpinMock.previousBalance),
              ),
              _BalanceRow(
                label: 'The spin',
                value: SpinMock.format(SpinMock.prizePoints),
                divider: true,
              ),
              _BalanceRow(
                label: 'New balance',
                value: SpinMock.format(SpinMock.newBalance),
                divider: true,
                total: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        WalkTarget(
          step: WalkStep.spinWon,
          child: PmPillButton(
            label: 'Got it',
            onPressed: Navigator.of(context).pop,
          ),
        ),
      ],
    );
  }
}

/// Row of the balance table on "You won!".
class _BalanceRow extends StatelessWidget {
  const _BalanceRow({
    required this.label,
    required this.value,
    this.divider = false,
    this.total = false,
  });

  final String label;
  final String value;
  final bool divider;

  /// "New balance": black label, coin + 18px value.
  final bool total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 12,
      ),
      decoration: divider
          ? const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.grey200)),
            )
          : null,
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyMediumMedium.copyWith(
                color: total ? AppColors.black : AppColors.grey600,
              ),
            ),
          ),
          if (total) ...[
            const PmIcon(PmIcons.powercoin, size: 16),
            const SizedBox(width: 2),
          ],
          Text(
            value,
            style:
                (total
                        ? AppTextStyles.bodyXLargeSemiBold
                        : AppTextStyles.bodyMediumSemiBold)
                    .copyWith(color: AppColors.warning600),
          ),
        ],
      ),
    );
  }
}
