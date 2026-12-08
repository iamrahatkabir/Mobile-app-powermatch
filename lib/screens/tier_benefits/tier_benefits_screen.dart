import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../components/cropped_image.dart';
import '../../components/pm_bottom_nav_bar.dart';
import '../../components/pm_icon.dart';
import '../../components/pm_pill_button.dart';
import '../../data/mock/applicant_home_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';

/// Tier benefits — from Home (Applicant) "See what you unlock at each tier" (Figma 24561:84159).
class TierBenefitsScreen extends StatelessWidget {
  const TierBenefitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.grey50,
        bottomNavigationBar: Container(
          color: AppColors.white,
          padding: EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md + MediaQuery.paddingOf(context).bottom,
          ),
          child: PmPillButton(
            label: 'Explore jobs →',
            onPressed: () => AppRoutes.openTab(PmNavTab.jobs),
          ),
        ),
        body: SingleChildScrollView(
          child: Stack(
            children: [
              // Orange gradient BG (500px in Figma, frame header at 44) + soft circle.
              Positioned(
                top: top - 44,
                left: 0,
                right: 0,
                height: 500,
                child: SvgPicture.asset('assets/images/tier_benefits/bg.svg', fit: BoxFit.fill),
              ),
              Positioned(
                top: top - 44 - 76,
                right: -33,
                child: SvgPicture.asset(
                  'assets/images/tier_benefits/ellipse.svg',
                  width: 161,
                  height: 161,
                ),
              ),
              SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    const _TopBar(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.sm,
                        12,
                        AppSpacing.sm,
                        AppSpacing.md,
                      ),
                      child: Image.asset(
                        'assets/images/tier_benefits/hero.png',
                        width: 317,
                        height: 200,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(32, AppSpacing.sm, 32, AppSpacing.md),
                      child: Column(
                        children: [
                          Text(
                            'Grow your PowerMatch tier',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.headingH5.copyWith(color: AppColors.grey800),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'Work more, unlock more benefits, and move up through the tiers.',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.textSmRegular.copyWith(color: AppColors.grey600),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.md,
                        0,
                        AppSpacing.md,
                        AppSpacing.md,
                      ),
                      child: Column(
                        children: [
                          for (final (i, tier) in ApplicantHomeMock.tierBenefits.indexed) ...[
                            if (i > 0) const SizedBox(height: 12),
                            _TierCard(tier: tier, style: _TierStyle.values[i]),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
      child: Row(
        children: [
          GestureDetector(
            onTap: Navigator.of(context).pop,
            child: const SizedBox(
              width: 40,
              height: 40,
              child: Center(child: PmIcon(PmIcons.arrowLeft, size: 20)),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'Tier benefits',
            style: AppTextStyles.bodyLargeSemiBold.copyWith(color: AppColors.grey800),
          ),
        ],
      ),
    );
  }
}

/// Card background per tier (Figma gradients).
enum _TierStyle {
  holdspiller([Color(0xFFFCF6BD), AppColors.white], [0, 0.817]),
  stamspiller([Color(0x66D1E9FF), AppColors.white], [0, 0.713]),
  anforer([AppColors.warning50, AppColors.white], [0, 1]);

  const _TierStyle(this.colors, this.stops);

  final List<Color> colors;
  final List<double> stops;
}

class _TierCard extends StatelessWidget {
  const _TierCard({required this.tier, required this.style});

  final TierBenefits tier;
  final _TierStyle style;

  @override
  Widget build(BuildContext context) {
    final body = AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey800);
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.grey100),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: style.colors,
          stops: style.stops,
        ),
      ),
      child: Stack(
        children: [
          if (style == _TierStyle.anforer)
            // Light rays behind the top tier: 10% opacity, Figma crop.
            Positioned(
              left: -1,
              top: -1,
              child: Opacity(
                opacity: 0.1,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  child: const CroppedImage(
                    asset: 'assets/images/spin/rays.png',
                    width: 343,
                    height: 300,
                    left: -0.0073,
                    top: -0.1056,
                    scaleWidth: 1.0146,
                    scaleHeight: 1.16,
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CroppedImage(
                      asset: 'assets/images/home/tier_icons_sprite.png',
                      width: 20,
                      height: 22,
                      left: tier.spriteLeft,
                      top: tier.spriteTop,
                      scaleWidth: 4.3846,
                      scaleHeight: 2.6435,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      tier.name,
                      style: AppTextStyles.bodyXLargeMedium.copyWith(color: AppColors.grey800),
                    ),
                    Expanded(
                      child: Text(tier.requirement, textAlign: TextAlign.right, style: body),
                    ),
                  ],
                ),
                if (tier.highlight != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    tier.highlight!,
                    style: AppTextStyles.bodyLargeMedium.copyWith(color: AppColors.grey800),
                  ),
                ],
                SizedBox(height: tier.highlight != null ? 12 : AppSpacing.md),
                for (final (i, (icon, text)) in tier.benefits.indexed) ...[
                  if (i > 0) const SizedBox(height: 12),
                  Row(
                    children: [
                      SizedBox(width: 20, height: 20, child: Center(child: SvgPicture.asset(icon))),
                      const SizedBox(width: 12),
                      Expanded(child: Text(text, style: body)),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
