import 'dart:math' as math;

import 'package:flutter/gestures.dart';

import 'package:material_ui/material_ui.dart';

import '../../../components/cropped_image.dart';
import '../../../components/spin_wheel.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import 'applicant_widgets.dart';

/// Home promo banners, 280×130, shown in a left-right scroll row
/// (Figma "Referral, Spin wheel, PowerShop Banner" 19133:28655).

/// Left-right scroll row of banners, 8px apart, 16px side padding.
/// Mouse drag also scrolls it (desktop web prototype).
class PromoBannerRow extends StatelessWidget {
  const PromoBannerRow({super.key, required this.banners});

  final List<Widget> banners;

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: const DragScrollBehavior(),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Row(
          children: [
            for (final (i, banner) in banners.indexed) ...[
              if (i > 0) const SizedBox(width: AppSpacing.sm),
              banner,
            ],
          ],
        ),
      ),
    );
  }
}

/// Lets a mouse drag scroll, like a finger (horizontal rows on desktop web).
class DragScrollBehavior extends MaterialScrollBehavior {
  const DragScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
  };
}

/// "Refer a friend" banner (Figma 24561:82689).
class ReferBanner extends StatelessWidget {
  const ReferBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return _BannerShell(
      background: null,
      children: [
        Positioned.fill(
          child: Opacity(
            opacity: 0.2,
            child: Image.asset(
              'assets/images/home/applicant/refer_bg.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        const Positioned(
          right: -1,
          top: -1,
          child: CroppedImage(
            asset: 'assets/images/home/applicant/refer_hands.png',
            width: 164,
            height: 130,
            left: 0,
            top: 0.1113,
            scaleWidth: 1,
            scaleHeight: 0.8896,
          ),
        ),
        const _BannerText(
          title: 'Refer a friend, earn up to 2,000 PP',
          titleWidth: 157,
          button: 'Invite',
        ),
      ],
    );
  }
}

/// "Spin the wheel" banner (Figma 24561:82696). Tap → [onTap] (opens the "Spin unlocks" sheet).
class SpinBanner extends StatelessWidget {
  const SpinBanner({super.key, this.onTap});

  final VoidCallback? onTap;

  static const _sprite = 'assets/images/spin/coins_sprite.png';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: _BannerShell(
        background: AppColors.primary50,
        children: [
          const _BannerText(
            title: 'Spin the wheel & win rewards',
            titleWidth: 128,
            button: 'Spin now',
          ),
          const Positioned(
            left: 143,
            top: 4,
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x1F101828),
                    offset: Offset(0, 5.143),
                    blurRadius: 5.143,
                  ),
                ],
              ),
              child: SpinWheel(),
            ),
          ),
          Positioned(
            left: 245,
            top: 114,
            child: _flip(
              Image.asset(
                'assets/images/spin/coin.png',
                width: 22,
                height: 21,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 241,
            top: -10,
            child: _flip(
              const CroppedImage(
                asset: _sprite,
                width: 27,
                height: 24,
                left: -0.4718,
                top: -1.2436,
                scaleWidth: 3.5646,
                scaleHeight: 5.9202,
              ),
            ),
          ),
          Positioned(
            left: 98,
            top: 89,
            width: 67.455,
            height: 69.137,
            child: Center(
              child: Transform.rotate(
                angle: 38.62 * math.pi / 180,
                child: const CroppedImage(
                  asset: 'assets/images/spin/gift.png',
                  width: 43.244,
                  height: 53.943,
                  left: -0.3691,
                  top: -0.3306,
                  scaleWidth: 1.7113,
                  scaleHeight: 1.6198,
                ),
              ),
            ),
          ),
          const Positioned(
            left: 89,
            top: -10,
            child: CroppedImage(
              asset: _sprite,
              width: 32,
              height: 28,
              left: -0.8603,
              top: -5.3215,
              scaleWidth: 6.5002,
              scaleHeight: 11.0511,
            ),
          ),
        ],
      ),
    );
  }

  /// Figma: rotate(180°) + scaleY(−1) = mirrored left↔right.
  static Widget _flip(Widget child) =>
      Transform.flip(flipX: true, child: child);
}

class _BannerShell extends StatelessWidget {
  const _BannerShell({required this.background, required this.children});

  final Color? background;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 130,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.grey100),
      ),
      child: Stack(clipBehavior: Clip.none, children: children),
    );
  }
}

class _BannerText extends StatelessWidget {
  const _BannerText({
    required this.title,
    required this.titleWidth,
    required this.button,
  });

  final String title;
  final double titleWidth;
  final String button;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: titleWidth,
              child: Text(
                title,
                style: AppTextStyles.bodyLargeSemiBold.copyWith(
                  color: AppColors.grey800,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            SmallPillButton(label: button),
          ],
        ),
      ),
    );
  }
}
