import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import 'applicant_widgets.dart';

const _dir = 'assets/images/home/applicant';

/// "Finish your profile & get jobs faster" card with a 65% ring (Figma 24872:27741).
/// Home — Applicant, after the guided tutorial.
class FinishProfileCard extends StatelessWidget {
  const FinishProfileCard({super.key, this.onComplete});

  final VoidCallback? onComplete;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.grey100),
      ),
      child: Stack(
        children: [
          // Soft yellow on the left, fading out to the right.
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerRight,
                  end: Alignment.centerLeft,
                  colors: [
                    AppColors.primary300.withValues(alpha: 0),
                    AppColors.primary300.withValues(alpha: 0.7),
                  ],
                  stops: const [0.12536, 0.5277],
                ),
              ),
            ),
          ),
          const Positioned(right: 85.5, top: -25, child: _Coins()),
          Positioned(
            // Figma: left 201 on the 343px card; kept with the coins on wider phones.
            right: 112,
            top: 32,
            child: Image.asset(
              '$_dir/profile_briefcase.png',
              width: 28,
              height: 28,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.medium,
            ),
          ),
          const Positioned(right: 15, top: 0, bottom: 0, child: Center(child: _ProfileRing())),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md - 1), // + 1px border = 16
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Finish your profile &\nget jobs faster',
                  style: AppTextStyles.bodyLargeSemiBold.copyWith(color: AppColors.grey800),
                ),
                const SizedBox(height: AppSpacing.sm),
                SmallPillButton(label: 'Complete profile', onTap: onComplete),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Six loose PowerPoint coins at the top (Figma "Point", 78.5×75).
class _Coins extends StatelessWidget {
  const _Coins();

  static const _coins = [
    Rect.fromLTWH(0, 46, 20, 20),
    Rect.fromLTWH(0.5, 6, 27, 26),
    Rect.fromLTWH(35, 40, 13, 12),
    Rect.fromLTWH(52.5, 0, 26, 25),
    Rect.fromLTWH(56, 56, 20, 19),
    Rect.fromLTWH(59, 34, 14, 13),
  ];

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.8,
      child: SizedBox(
        width: 78.5,
        height: 75,
        child: Stack(
          children: [
            for (final coin in _coins)
              Positioned.fromRect(
                rect: coin,
                child: Image.asset(
                  '$_dir/profile_coin.png',
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.medium,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// 70px ring with "65%" (Figma "Ring"; the SVGs include their stroke bleed).
class _ProfileRing extends StatelessWidget {
  const _ProfileRing();

  static const _trackSize = 68.37;
  static const _progressWidth = 62.503;
  static const _inset = (70 - _trackSize) / 2 - 0.43;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      height: 70,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: _inset,
            top: _inset,
            child: SvgPicture.asset(
              '$_dir/profile_ring_track.svg',
              width: _trackSize,
              height: _trackSize,
            ),
          ),
          Positioned(
            left: _inset + _trackSize - _progressWidth,
            top: _inset,
            child: SvgPicture.asset(
              '$_dir/profile_ring_65.svg',
              width: _progressWidth,
              height: _trackSize,
            ),
          ),
          Text('65%', style: AppTextStyles.bodyMediumSemiBold.copyWith(color: AppColors.grey800)),
        ],
      ),
    );
  }
}
