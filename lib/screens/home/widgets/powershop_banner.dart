import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';

const _bg = 'assets/images/home/powershop_banner.png';
const _phone = 'assets/images/home/powershop_phone.png';

/// PowerShop promo banner with phone screenshots.
class PowershopBanner extends StatelessWidget {
  const PowershopBanner({super.key, this.onExplore});

  final VoidCallback? onExplore;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.grey100),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(opacity: 0.6, child: Image.asset(_bg, fit: BoxFit.cover)),
          ),
          // Phone screenshots, anchored to the right edge like the design.
          Positioned(
            right: -5,
            top: -44,
            child: Image.asset(_phone, width: 90, height: 188, fit: BoxFit.cover),
          ),
          Positioned(
            right: 28,
            top: 16,
            child: Image.asset(_phone, width: 140, height: 292, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('PowerShop', style: AppTextStyles.bodyLargeSemiBold),
                SizedBox(
                  width: 134, // 130 in Figma; +4 so web text wraps to 2 lines like the design
                  child: Text(
                    'Wolt, Netflix, Xbox etc gift cards & more...',
                    style: AppTextStyles.bodySmallRegular,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                ShadButton(
                  height: 32,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  backgroundColor: AppColors.white,
                  hoverBackgroundColor: AppColors.grey50,
                  pressedBackgroundColor: AppColors.grey100,
                  decoration: ShadDecoration(
                    border: ShadBorder.all(radius: BorderRadius.circular(56)),
                  ),
                  onPressed: onExplore,
                  child: Text('Explore Shop', style: AppTextStyles.bodySmallMedium),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
