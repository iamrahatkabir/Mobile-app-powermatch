import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../components/pm_icon.dart';
import '../../../data/mock/profile_checklist_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';
import '../../jobs/widgets/reward_popup.dart';

/// "A complete profile gets more job offers": five steps with PowerPoints each
/// (Figma 24963:56114, first step done 24963:57207).
class ProfileChecklistSheet extends StatelessWidget {
  const ProfileChecklistSheet({super.key});

  /// Opens the checklist. A tapped step counts as done (its own screen is not designed yet):
  /// the reward popup shows, then the checklist again with the step ticked. After the last
  /// step the checklist stays closed: Jobs for You shows the Loading screen.
  static Future<void> show(BuildContext context) async {
    while (true) {
      final step = await _open(context);
      if (step == null || !context.mounted) return;
      await RewardPopup.show(
        context,
        points: ProfileChecklistMock.stepPoints,
        powerShopButton: false,
      );
      // After the popup, so the screen behind it doesn't change while it is open.
      ProfileChecklistMock.done.value = {...ProfileChecklistMock.done.value, step};
      if (ProfileChecklistMock.allDone || !context.mounted) return;
    }
  }

  /// Returns the tapped step, or null when closed.
  static Future<ProfileStep?> _open(BuildContext context) => showModalBottomSheet<ProfileStep>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.white,
    barrierColor: AppColors.black.withValues(alpha: 0.4),
    clipBehavior: Clip.antiAlias,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (_) => const ProfileChecklistSheet(),
  );

  @override
  Widget build(BuildContext context) {
    final done = ProfileChecklistMock.done.value;
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.warning200, AppColors.white],
          stops: [0, 0.3935],
        ),
      ),
      child: Stack(
        children: [
          // 400px rays behind the briefcase, 1.5px left of the centre.
          Positioned(
            top: -137,
            left: -100,
            right: -97,
            child: Center(
              child: Opacity(
                opacity: 0.4,
                child: SvgPicture.asset(
                  'assets/images/jobs/checklist_rays.svg',
                  width: 400,
                  height: 400,
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.xl,
              AppSpacing.md,
              AppSpacing.lg + MediaQuery.paddingOf(context).bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/images/jobs/matching_briefcase.png', width: 80, height: 80),
                const SizedBox(height: AppSpacing.xs),
                SizedBox(
                  width: 255,
                  child: Text(
                    'A complete profile gets more job offers',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.headingH4Bold.copyWith(color: AppColors.grey900),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Complete your profile and Earn up to ${ProfileChecklistMock.totalPoints} PP',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600),
                ),
                const SizedBox(height: 20),
                for (final (i, step) in ProfileChecklistMock.steps.indexed) ...[
                  if (i > 0) const SizedBox(height: 12),
                  _StepRow(step: step, done: done.contains(step)),
                ],
              ],
            ),
          ),
          Positioned(
            top: AppSpacing.md,
            right: AppSpacing.md,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: const BoxDecoration(color: AppColors.grey100, shape: BoxShape.circle),
                child: const PmIcon(PmIcons.xClose, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Circle, title and text, points, arrow. Done: green tick, no points or arrow, no tap.
class _StepRow extends StatelessWidget {
  const _StepRow({required this.step, required this.done});

  final ProfileStep step;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: done ? null : () => Navigator.of(context).pop(step),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.grey200),
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Row(
          children: [
            PmIcon(done ? PmIcons.tickCircleGreen : PmIcons.circle24, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    done ? step.doneTitle : step.title,
                    style: AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.grey800),
                  ),
                  Text(
                    step.text,
                    style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey500),
                  ),
                ],
              ),
            ),
            if (!done) ...[
              const SizedBox(width: 12),
              Text(
                '+${ProfileChecklistMock.stepPoints} PP',
                style: AppTextStyles.bodyMediumSemiBold.copyWith(color: AppColors.warning600),
              ),
              const SizedBox(width: 12),
              const PmIcon(PmIcons.arrowRight24, size: 24),
            ],
          ],
        ),
      ),
    );
  }
}
