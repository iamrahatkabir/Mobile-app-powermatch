import 'package:material_ui/material_ui.dart';

import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../components/spin_wheel.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';

/// "Work, Spin & Win!" sheet — tap on the Spin banner, Home Applicant (Figma 24610:55390).
class SpinLockedSheet extends StatelessWidget {
  const SpinLockedSheet({super.key, required this.onExploreJobs});

  final VoidCallback onExploreJobs;

  static Future<void> show(BuildContext context, {required VoidCallback onExploreJobs}) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      barrierColor: AppColors.black.withValues(alpha: 0.4),
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SpinLockedSheet(onExploreJobs: onExploreJobs),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Light rays behind the wheel: 375×380 at top −64, 30% opacity.
        Positioned(
          left: 0,
          right: 0,
          top: -64,
          height: 380,
          child: Opacity(
            opacity: 0.3,
            child: Image.asset('assets/images/spin/rays.png', fit: BoxFit.cover),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.md,
            48,
            AppSpacing.md,
            AppSpacing.lg + MediaQuery.paddingOf(context).bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Color(0x1F101828), offset: Offset(0, 12), blurRadius: 12),
                  ],
                ),
                child: SpinWheel(size: 280, locked: true),
              ),
              const SizedBox(height: 36), // 20 gap + 16 card padding
              Text(
                'Work, Spin & Win!',
                textAlign: TextAlign.center,
                style: AppTextStyles.headingH4Bold.copyWith(color: AppColors.grey900),
              ),
              Text(
                'Get hired, earn rewards, and spin for exciting prizes like a PS5, vacation, '
                'boots, and more!',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600),
              ),
              const SizedBox(height: 20),
              PmPillButton(
                label: 'Explore your job matches',
                large: true,
                onPressed: onExploreJobs,
              ),
            ],
          ),
        ),
        Positioned(
          top: AppSpacing.md,
          right: AppSpacing.md,
          child: GestureDetector(
            onTap: Navigator.of(context).pop,
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: const BoxDecoration(color: AppColors.grey100, shape: BoxShape.circle),
              child: const PmIcon(PmIcons.xClose, size: 20),
            ),
          ),
        ),
      ],
    );
  }
}
