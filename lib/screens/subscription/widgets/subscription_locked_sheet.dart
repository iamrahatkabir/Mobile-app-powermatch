import 'package:material_ui/material_ui.dart';

import '../../../app_routes.dart';
import '../../../components/pm_bottom_nav_bar.dart';
import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../data/mock/subscription_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';

/// "Reach Stamspiller to unlock" sheet — Claim on a subscription page (Figma 24610:53901).
class SubscriptionLockedSheet extends StatelessWidget {
  const SubscriptionLockedSheet({super.key, required this.subscription});

  final Subscription subscription;

  static Future<void> show(BuildContext context, Subscription subscription) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      barrierColor: AppColors.black.withValues(alpha: 0.4),
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SubscriptionLockedSheet(subscription: subscription),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      // Light yellow at the top fading to white (Figma: #FCF6BD → white at 44%).
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFCF6BD), AppColors.white],
          stops: [0, 0.444],
        ),
      ),
      child: Stack(
        children: [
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
                // 100px logo; the image is 140px with its shadow (Figma inset −8% −20% −32%).
                SizedBox(
                  width: 100,
                  height: 100,
                  child: OverflowBox(
                    maxWidth: 140,
                    maxHeight: 140,
                    alignment: const Alignment(0, -0.6),
                    child: Image.asset(subscription.logoGlow, width: 140, height: 140),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  subscription.lockedTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.headingH4Bold.copyWith(color: AppColors.grey900),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  subscription.lockedText,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600),
                ),
                const SizedBox(height: 20),
                PmPillButton(
                  label: 'Explore your job matches',
                  onPressed: () {
                    Navigator.of(context).pop();
                    AppRoutes.openTab(PmNavTab.jobs);
                  },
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
                width: 44,
                height: 44,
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
