import 'package:material_ui/material_ui.dart';

import '../../../components/cropped_image.dart';
import '../../../components/pm_icon.dart';
import '../../../data/mock/applicant_home_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import 'promo_banners.dart';

/// Parts of Home — Applicant, no job (Figma section 24561:82579).

/// 32px pill button used on the home cards (Figma "Button", small).
class SmallPillButton extends StatelessWidget {
  const SmallPillButton({super.key, required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.primary600,
          borderRadius: BorderRadius.circular(56),
        ),
        child: Center(
          widthFactor: 1,
          child: Text(
            label,
            style: AppTextStyles.bodySmallMedium.copyWith(
              color: AppColors.grey800,
            ),
          ),
        ),
      ),
    );
  }
}

/// "Your tier journey" card with the 3 grey tier icons (Figma 24561:82604).
class TierJourneyCard extends StatelessWidget {
  const TierJourneyCard({super.key, this.onSeeTiers});

  final VoidCallback? onSeeTiers;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: AppShadows.dropShadow24,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.grey100, width: 2),
                ),
                child: const CroppedImage(
                  asset: 'assets/images/home/tier_icons_sprite.png',
                  width: 22,
                  height: 24,
                  left: -0.3558,
                  top: -0.7913,
                  scaleWidth: 4.3846,
                  scaleHeight: 2.6435,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your tier journey',
                      style: AppTextStyles.bodyLargeSemiBold.copyWith(
                        color: AppColors.grey800,
                      ),
                    ),
                    Text(
                      'Holdspiller starts at your first approved hour',
                      style: AppTextStyles.bodySmallRegular.copyWith(
                        color: AppColors.grey500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 59,
            child: Stack(
              children: [
                Positioned(
                  left: 29,
                  right: 29,
                  top: 18,
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.grey200,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (final (name, icon) in ApplicantHomeMock.tiers)
                      _TierStep(name: name, icon: icon),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          GestureDetector(
            onTap: onSeeTiers,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: AppColors.orange50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'See what you unlock at each tier',
                      style: AppTextStyles.bodySmallMedium.copyWith(
                        color: AppColors.orange600,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  const PmIcon(PmIcons.arrowRightOrange, size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TierStep extends StatelessWidget {
  const _TierStep({required this.name, required this.icon});

  final String name;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 64,
      child: Column(
        children: [
          // Figma stretches the image into a 36×40 box.
          Image.asset(icon, width: 36, height: 40, fit: BoxFit.fill),
          const SizedBox(height: 2),
          Text(
            name,
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.visible,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmallRegular.copyWith(
              color: AppColors.grey500,
            ),
          ),
        ],
      ),
    );
  }
}

/// "Get Your First Job" card (Figma 24561:82629).
class FirstJobCard extends StatelessWidget {
  const FirstJobCard({super.key, this.onExploreJobs});

  final VoidCallback? onExploreJobs;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.grey100),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.9,
              child: Image.asset(
                'assets/images/home/applicant/first_job_bg.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Positioned(
            left: 207,
            top: 19,
            child: CroppedImage(
              asset: 'assets/images/home/applicant/first_job_helmet.png',
              width: 129,
              height: 96,
              left: -0.0864,
              top: -0.1169,
              scaleWidth: 1.1358,
              scaleHeight: 1.5358,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Get Your First Job',
                  style: AppTextStyles.bodyLargeMedium.copyWith(
                    color: AppColors.grey800,
                  ),
                ),
                Text(
                  'Unlock Points, Cards & Tier',
                  style: AppTextStyles.textSmRegular.copyWith(
                    color: AppColors.grey600,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                SmallPillButton(label: 'Explore jobs →', onTap: onExploreJobs),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "What you'll unlock" title + horizontally scrolling cards (Figma 24561:82636).
class UnlockSection extends StatelessWidget {
  const UnlockSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Row(
            children: [
              Text(
                "What you'll unlock",
                style: AppTextStyles.bodySmallMedium.copyWith(
                  color: AppColors.grey500,
                ),
              ),
              const PmIcon(PmIcons.arrowRight14, size: 14),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          // Figma card is 161px; Flutter draws the 1px border outside the content, so +2.
          height: 163,
          child: ScrollConfiguration(
            behavior: const DragScrollBehavior(),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              itemCount: ApplicantHomeMock.unlocks.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (_, i) =>
                  _UnlockCard(item: ApplicantHomeMock.unlocks[i]),
            ),
          ),
        ),
      ],
    );
  }
}

class _UnlockCard extends StatelessWidget {
  const _UnlockCard({required this.item});

  final UnlockItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.grey100),
      ),
      child: Stack(
        children: [
          Image.asset(item.image, width: 150, height: 100, fit: BoxFit.cover),
          Padding(
            // Figma: image is 100px tall, the logo overlaps its last 24px.
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.sm,
              76,
              AppSpacing.sm,
              AppSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _logo(),
                Text(
                  item.title,
                  maxLines: 1,
                  overflow: TextOverflow.clip,
                  style: AppTextStyles.bodyMediumMedium.copyWith(
                    color: AppColors.grey800,
                  ),
                ),
                Text(
                  item.subtitle,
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

  Widget _logo() {
    final image = item.netflixCrop
        ? const CroppedImage(
            asset: 'assets/images/home/applicant/logo_netflix.png',
            width: 40,
            height: 40,
            left: -0.15,
            top: 0.0729,
            scaleWidth: 1.275,
            scaleHeight: 0.8542,
          )
        : Image.asset(item.logo, width: 40, height: 40, fit: BoxFit.cover);
    return Container(
      width: 40,
      height: 40,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: item.darkLogo ? AppColors.black : AppColors.white,
        shape: BoxShape.circle,
      ),
      foregroundDecoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.grey100),
      ),
      child: image,
    );
  }
}
