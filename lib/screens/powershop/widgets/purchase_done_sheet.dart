import 'package:material_ui/material_ui.dart';

import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../walkthrough/walkthrough.dart';

/// "Purchase Confirmed" bottom sheet (Figma 24539:77363).
/// Figma note: tapping "Saved to your Rewards" should open My Rewards — screen not built yet.
class PurchaseDoneSheet extends StatelessWidget {
  const PurchaseDoneSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      // Guided tutorial: don't let a scroll drag the sheet closed.
      enableDrag: !Walkthrough.isActive,
      backgroundColor: AppColors.white,
      barrierColor: AppColors.black.withValues(alpha: 0.2),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => const WalkPopup(child: PurchaseDoneSheet()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final close = Navigator.of(context).pop;
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16, 24, 16, 24 + MediaQuery.paddingOf(context).bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Success tick: success50 ring (p18) around a success400 64px circle.
              Container(
                padding: const EdgeInsets.all(18),
                decoration: const BoxDecoration(color: AppColors.success50, shape: BoxShape.circle),
                child: Container(
                  width: 64,
                  height: 64,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.success400,
                    shape: BoxShape.circle,
                  ),
                  child: const PmIcon(PmIcons.check30, size: 30),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Purchase Confirmed',
                textAlign: TextAlign.center,
                style: AppTextStyles.headingH4,
              ),
              const SizedBox(height: 4),
              SizedBox(
                width: 251,
                child: Text(
                  "We're preparing your reward. We'll notify you as soon as it's ready.",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.grey50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: AppColors.primary600,
                        shape: BoxShape.circle,
                      ),
                      child: const PmIcon(PmIcons.wallet, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Saved to your Rewards',
                            style: AppTextStyles.bodyMediumSemiBold.copyWith(
                              color: AppColors.grey900,
                            ),
                          ),
                          Text(
                            'Access "My Rewards" anytime from your profile.',
                            style: AppTextStyles.bodyMediumRegular.copyWith(
                              color: AppColors.grey500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              WalkTarget(
                step: WalkStep.gotIt,
                child: PmPillButton(label: 'Okay, got it', onPressed: close),
              ),
            ],
          ),
        ),
        Positioned(
          top: 16,
          right: 16,
          child: GestureDetector(
            onTap: close,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(color: AppColors.grey100, shape: BoxShape.circle),
              child: const PmIcon(PmIcons.close, size: 20),
            ),
          ),
        ),
      ],
    );
  }
}
