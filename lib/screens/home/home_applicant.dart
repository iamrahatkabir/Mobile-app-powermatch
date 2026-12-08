import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_bottom_nav_bar.dart';
import '../../components/pm_icon.dart';
import '../../data/mock/home_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import 'widgets/home_header.dart';
import 'widgets/yellow_background.dart';

/// Home — Applicant, no job yet (Figma: "Homepage - Applicant", node 22817:25537).
class HomeApplicant extends StatelessWidget {
  const HomeApplicant({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.grey50,
        bottomNavigationBar:
            PmBottomNavBar(tabs: PmNavTab.applicantTabs, active: PmNavTab.home, onTap: AppRoutes.openTab),
        body: SingleChildScrollView(
          child: Stack(
            children: [
              const YellowBackground(
                asset: 'assets/images/home/applicant_bg_color.svg',
                colorHeight: 160,
                designHeaderTop: 58,
              ),
              SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    const _ApplicantHeader(),
                    // Figma: yellow BG ends 29px below the header, then 140px top padding.
                    const SizedBox(height: 29 + 140),
                    _ProfileEmptyState(onViewProfile: () {}),
                    const SizedBox(height: 120),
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

class _ApplicantHeader extends StatelessWidget {
  const _ApplicantHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          ClipOval(
            child: Image.asset(HomeMock.avatar, width: 40, height: 40, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hi, ${HomeMock.userName}', style: AppTextStyles.bodyLargeSemiBold),
                Row(
                  children: [
                    Text(HomeMock.applicantWeekRange, style: AppTextStyles.bodySmallRegular),
                    const SizedBox(width: AppSpacing.xs),
                    const PmIcon(PmIcons.arrowDown, size: 16),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const NotificationButton(hasUnread: HomeMock.hasUnreadNotifications),
        ],
      ),
    );
  }
}

/// "Perfect matches start with your profile" + View Profile button.
class _ProfileEmptyState extends StatelessWidget {
  const _ProfileEmptyState({this.onViewProfile});

  final VoidCallback? onViewProfile;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      child: Column(
        children: [
          Image.asset(
            'assets/images/home/applicant_profile_illustration.png',
            width: 132.5,
            height: 110.5,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: 211,
            child: Text(
              'Perfect matches start with your profile 💪',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyLargeMedium,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'View and update your details to help PowerMatch find the best jobs made just for you.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey500),
          ),
          const SizedBox(height: AppSpacing.xl),
          ShadButton(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 28),
            backgroundColor: AppColors.primary600,
            hoverBackgroundColor: AppColors.primary700,
            pressedBackgroundColor: AppColors.primary700,
            decoration: ShadDecoration(
              border: ShadBorder.all(radius: BorderRadius.circular(56)),
            ),
            onPressed: onViewProfile,
            child: Text('View Profile  →', style: AppTextStyles.bodyMediumMedium),
          ),
        ],
      ),
    );
  }
}
