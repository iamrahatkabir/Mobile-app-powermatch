import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_icon.dart';
import '../../data/mock/notifications_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../walkthrough/walkthrough.dart';

/// Notifications (Figma 15925:20909). Opens from the bell button.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _TopBar(),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // Guided tutorial: only the notification for the current step.
                  for (final n in NotificationsMock.items.where(
                    (n) => !Walkthrough.isActive || n.walkStep == Walkthrough.step.value,
                  ))
                    NotificationItem(
                      notification: n,
                      onAction: n.actionRoute == null
                          ? null
                          // Tutorial v5: View Offer goes straight to Offer Details
                          // (skips Job details · Offer).
                          : Walkthrough.isActive &&
                                Walkthrough.v5 &&
                                n.walkStep == WalkStep.viewOffer
                          ? () => Navigator.of(context).pushNamed(AppRoutes.offerDetails)
                          : () =>
                                Navigator.of(context)
                                    .pushNamed(n.actionRoute!, arguments: n.actionArgument),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Back button + "Notifications", grey bottom line.
class _TopBar extends StatelessWidget {
  const _TopBar();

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
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 3), // 4 incl. 1px bottom stroke
          child: Row(
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  final nav = Navigator.of(context);
                  nav.canPop() ? nav.pop() : nav.pushReplacementNamed(AppRoutes.home);
                },
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(child: PmIcon(PmIcons.back, size: 20)),
                ),
              ),
              const SizedBox(width: 12),
              Text('Notifications', style: AppTextStyles.bodyLargeSemiBold),
            ],
          ),
        ),
      ),
    );
  }
}

/// One notification row (Figma: "Notification Item").
class NotificationItem extends StatelessWidget {
  const NotificationItem({super.key, required this.notification, this.onAction});

  final AppNotification notification;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final n = notification;
    final secondary = AppTextStyles.textSmRegular.copyWith(color: AppColors.grey600);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 15), // 16 incl. 1px bottom stroke
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.grey200)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: n.iconBackground,
              borderRadius: BorderRadius.circular(16),
            ),
            child: PmIcon(n.icon, size: 16),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Opacity(
                  opacity: n.isRead ? 0.5 : 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            n.title,
                            style: AppTextStyles.textSmMedium.copyWith(color: AppColors.grey700),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            n.time,
                            style: AppTextStyles.textXsRegular.copyWith(color: AppColors.grey600),
                          ),
                        ],
                      ),
                      Text.rich(
                        TextSpan(
                          style: secondary,
                          children: [
                            for (final part in n.message)
                              TextSpan(
                                text: part.text,
                                style: part.bold
                                    ? AppTextStyles.textSmMedium.copyWith(color: AppColors.grey800)
                                    : null,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (n.action != null) ...[
                  const SizedBox(height: 12),
                  WalkTarget(
                    step: n.walkStep ?? WalkStep.viewOffer,
                    child: GestureDetector(
                      onTap: onAction,
                      child: Text(
                        n.action!,
                        style: AppTextStyles.textSmMedium.copyWith(color: AppColors.blue700),
                      ),
                    ),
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
