import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../components/pm_icon.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import '../../home/widgets/home_header.dart';
import 'job_card.dart';

/// White top area: "Jobs for You" + bell, optional profile card below.
class JobsHeader extends StatelessWidget {
  const JobsHeader({super.key, this.profileCard});

  final Widget? profileCard;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: AppColors.grey200)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 11), // 12 incl. 1px bottom stroke
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: Text('Jobs for You', style: AppTextStyles.bodyLargeSemiBold)),
                  const SizedBox(width: 12),
                  const NotificationButton(hasUnread: true, outlined: true),
                ],
              ),
              if (profileCard != null) ...[const SizedBox(height: AppSpacing.md), profileCard!],
            ],
          ),
        ),
      ),
    );
  }
}

/// "80% Complete your profile…" card (Figma: profile-incomplete state).
class ProfileProgressCard extends StatelessWidget {
  const ProfileProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11), // 16/12 minus stroke
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.grey100),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Figma: vector at right 38 / top -14 of the card (SVG adds 12px bleed).
          const Positioned(
            right: 38 - 16 - 12,
            top: -14 - 12 - 12,
            child: StripesDecoration(asset: 'assets/images/jobs/stripes_light.svg'),
          ),
          Row(
            children: [
              const _ProgressRing(),
              const SizedBox(width: 12),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
                    children: [
                      TextSpan(
                        text: 'Complete your profile',
                        style: AppTextStyles.bodySmallSemiBold,
                      ),
                      const TextSpan(text: ' now to find better job matches faster.'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// 44px ring with "80%" (Figma assets drawn at 80%).
class _ProgressRing extends StatelessWidget {
  const _ProgressRing();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 44,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // 42.98px SVG (38.58 ring + stroke bleed), centred 0.27px up-left.
          Transform.translate(
            offset: const Offset(-0.27, -0.27),
            child: SvgPicture.asset(
              'assets/images/jobs/ring_track.svg',
              width: 42.975,
              height: 42.975,
            ),
          ),
          Transform.translate(
            offset: const Offset(-0.27, -0.27),
            child: SvgPicture.asset(
              'assets/images/jobs/ring_progress_80.svg',
              width: 42.975,
              height: 42.975,
            ),
          ),
          Transform.translate(
            offset: const Offset(-1.4, 0),
            child: Text('80%', style: AppTextStyles.bodySmallMedium),
          ),
        ],
      ),
    );
  }
}

/// Search field + filter button.
class JobsSearchBar extends StatelessWidget {
  const JobsSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ShadInput(
            placeholder: const Text('Search'),
            placeholderStyle: AppTextStyles.bodyLargeRegular.copyWith(color: AppColors.grey400),
            style: AppTextStyles.bodyLargeRegular.copyWith(color: AppColors.grey800),
            padding: const EdgeInsets.all(11), // Figma 12 minus 1px stroke
            gap: 12,
            leading: const PmIcon(PmIcons.search, size: 24),
            decoration: ShadDecoration(
              color: AppColors.white,
              border: ShadBorder.all(
                color: AppColors.grey200,
                radius: BorderRadius.circular(AppRadius.md),
              ),
              focusedBorder: ShadBorder.all(
                color: AppColors.grey200,
                radius: BorderRadius.circular(AppRadius.md),
              ),
              disableSecondaryBorder: true,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        GestureDetector(
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: AppColors.white,
              border: Border.all(color: AppColors.grey200),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const PmIcon(PmIcons.filter, size: 24),
          ),
        ),
      ],
    );
  }
}

/// Illustration + title + message + action (no matches states).
class JobsEmptyState extends StatelessWidget {
  const JobsEmptyState({super.key, required this.message, required this.action});

  final Widget message;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 48),
      child: Column(
        children: [
          SizedBox(
            width: 120,
            height: 120,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Exported with its drop shadow; Figma box starts 5.81px down.
                Positioned(
                  left: 0,
                  top: 5.81,
                  child: Image.asset(
                    'assets/images/jobs/no_matches_illustration.png',
                    width: 122.33,
                    height: 135.67,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 211,
            child: Text(
              'No matches so far',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyLargeMedium,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          message,
          const SizedBox(height: 20),
          action,
        ],
      ),
    );
  }
}
