import 'package:material_ui/material_ui.dart';

import '../../../data/mock/home_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import 'section_title.dart';

/// "Benefits for Anfører" title + horizontal list of benefit cards.
class BenefitsSection extends StatelessWidget {
  const BenefitsSection({
    super.key,
    required this.tierName,
    required this.benefits,
  });

  final String tierName;
  final List<Benefit> benefits;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: SectionTitle('Benefits for $tierName'),
        ),
        const SizedBox(height: AppSpacing.md),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < benefits.length; i++) ...[
                if (i > 0) const SizedBox(width: AppSpacing.sm),
                _BenefitCard(benefit: benefits[i]),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _BenefitCard extends StatelessWidget {
  const _BenefitCard({required this.benefit});

  final Benefit benefit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.grey100),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Stack(
        children: [
          Image.asset(
            benefit.image,
            width: 150,
            height: 100,
            fit: BoxFit.cover,
          ),
          Padding(
            // Logo overlaps the image by 24px (Figma: image margin-bottom -24).
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.sm,
              76,
              AppSpacing.sm,
              AppSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Logo(benefit: benefit),
                Text(benefit.title, style: AppTextStyles.bodyMediumMedium),
                Text(
                  benefit.subtitle,
                  style: AppTextStyles.bodySmallRegular.copyWith(
                    color: AppColors.grey500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.benefit});

  final Benefit benefit;

  @override
  Widget build(BuildContext context) {
    final insets = benefit.logoInsets;
    final size = benefit.logoSize;
    return Container(
      width: 40,
      height: 40,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: benefit.logoBackground,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.grey100),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (insets != null)
            Positioned(
              left: insets.left,
              top: insets.top,
              right: insets.right,
              bottom: insets.bottom,
              child: Image.asset(benefit.logo, fit: BoxFit.cover),
            )
          else if (size != null)
            Center(
              child: Image.asset(
                benefit.logo,
                width: size.width,
                height: size.height,
                fit: BoxFit.cover,
              ),
            ),
        ],
      ),
    );
  }
}
