import 'package:material_ui/material_ui.dart';

import '../../../app_routes.dart';
import '../../../components/pm_icon.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../theme/app_theme.dart';

/// Avatar, greeting, powercoin badge and notification button.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.name,
    required this.avatar,
    required this.powercoins,
    required this.hasUnread,
    this.showCoinArrow = false,
  });

  final String name;
  final String avatar;
  final String powercoins;
  final bool hasUnread;

  /// Small arrow after the coin count (Applicant home).
  final bool showCoinArrow;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          ClipOval(
            child: Image.asset(
              avatar,
              width: 40,
              height: 40,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hi, $name', style: AppTextStyles.bodyMediumMedium),
                const SizedBox(height: 2),
                _CoinBadge(value: powercoins, showArrow: showCoinArrow),
              ],
            ),
          ),
          const SizedBox(width: 12),
          NotificationButton(hasUnread: hasUnread),
        ],
      ),
    );
  }
}

class _CoinBadge extends StatelessWidget {
  const _CoinBadge({required this.value, this.showArrow = false});

  final String value;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(2, 2, 4, 2),
      decoration: BoxDecoration(
        color: AppColors.warning50,
        border: Border.all(color: AppColors.primary700),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const PmIcon(PmIcons.powercoin, size: 17),
          const SizedBox(width: 2),
          Text(
            value,
            style: AppTextStyles.bodySmallSemiBold.copyWith(
              color: AppColors.warning600,
            ),
          ),
          if (showArrow) ...[
            const SizedBox(width: 2),
            const PmIcon(PmIcons.arrowCoin, size: 12),
          ],
        ],
      ),
    );
  }
}

/// Round bell button with unread dot; opens Notifications. Yellow on Home; white with border when [outlined].
class NotificationButton extends StatelessWidget {
  const NotificationButton({
    super.key,
    required this.hasUnread,
    this.outlined = false,
  });

  final bool hasUnread;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pushNamed(AppRoutes.notifications),
      child: _bell(),
    );
  }

  Widget _bell() {
    return Container(
      width: 40,
      height: 40,
      decoration: outlined
          ? BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.grey200),
            )
          : const BoxDecoration(
              color: AppColors.primary400,
              shape: BoxShape.circle,
            ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const PmIcon(PmIcons.notification, size: 20),
          if (hasUnread)
            Positioned(
              // Outlined: 7px inside the 1px border = 8px from the edge, same as yellow.
              top: outlined ? 7 : 8,
              right: outlined ? 7 : 8,
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: AppColors.success500,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: outlined ? AppColors.white : AppColors.primary500,
                    width: 1.5,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
