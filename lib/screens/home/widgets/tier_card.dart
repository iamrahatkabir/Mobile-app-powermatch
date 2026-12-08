import 'package:material_ui/material_ui.dart';

import '../../../components/cropped_image.dart';
import '../../../components/pm_icon.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';

const _sprite = 'assets/images/home/tier_icons_sprite.png';
const _anforerIcon = 'assets/images/home/anforer_icon.png';

/// Tier progress card: current tier, hours to next tier, 3-step progress.
class TierCard extends StatelessWidget {
  const TierCard({
    super.key,
    required this.currentTier,
    required this.nextTier,
    required this.hoursToNext,
    required this.progress,
  });

  final String currentTier;
  final String nextTier;
  final int hoursToNext;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadows.dropShadow24,
      ),
      child: Column(
        children: [
          _header(),
          const SizedBox(height: AppSpacing.md),
          _progress(),
        ],
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.grey100, width: 2),
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: const _StamspillerIcon(width: 21, height: 24),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(currentTier, style: AppTextStyles.bodyLargeSemiBold),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '$hoursToNext hours ',
                      style: AppTextStyles.bodySmallMedium.copyWith(
                        color: AppColors.grey900,
                      ),
                    ),
                    TextSpan(
                      text: 'to ',
                      style: AppTextStyles.bodySmallRegular.copyWith(
                        color: AppColors.grey500,
                      ),
                    ),
                    TextSpan(
                      text: nextTier,
                      style: AppTextStyles.bodySmallMedium.copyWith(
                        color: AppColors.warning500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: const BoxDecoration(
            color: AppColors.grey100,
            shape: BoxShape.circle,
          ),
          child: const PmIcon(PmIcons.arrowIcon, size: 20),
        ),
      ],
    );
  }

  Widget _progress() {
    return Stack(
      children: [
        // Progress line behind the tier icons (29px in from each side, 18px down).
        Positioned(
          left: 29,
          right: 30,
          top: 18,
          child: Container(
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.grey200,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary600,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const _TierStep(
              label: 'Holdspiller',
              icon: CroppedImage(
                asset: _sprite,
                width: 36,
                height: 40,
                left: -0.3558,
                top: -0.7913,
                scaleWidth: 4.3846,
                scaleHeight: 2.6435,
              ),
            ),
            const _TierStep(
              label: 'Stamspiller',
              icon: _StamspillerIcon(width: 36, height: 40),
            ),
            _TierStep(
              label: nextTier,
              muted: true,
              icon: Image.asset(
                _anforerIcon,
                width: 36,
                height: 40,
                fit: BoxFit.fill,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StamspillerIcon extends StatelessWidget {
  const _StamspillerIcon({required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) => CroppedImage(
    asset: _sprite,
    width: width,
    height: height,
    left: -1.70,
    top: -0.7747,
    scaleWidth: 4.3846,
    scaleHeight: 2.6435,
  );
}

class _TierStep extends StatelessWidget {
  const _TierStep({
    required this.label,
    required this.icon,
    this.muted = false,
  });

  final String label;
  final Widget icon;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      child: Column(
        children: [
          icon,
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            softWrap: false,
            overflow: TextOverflow.visible,
            style: AppTextStyles.bodySmallRegular.copyWith(
              color: muted ? AppColors.grey500 : AppColors.black,
            ),
          ),
        ],
      ),
    );
  }
}
