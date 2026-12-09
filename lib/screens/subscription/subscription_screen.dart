import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../components/pm_icon.dart';
import '../../components/pm_pill_button.dart';
import '../../data/mock/subscription_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/app_theme.dart';
import '../home/widgets/applicant_widgets.dart';
import 'widgets/subscription_locked_sheet.dart';

/// Subscription benefit page, e.g. Wolt+ (Figma 24610:53651). Opened from a Home benefit card.
/// Claim → "Reach Stamspiller to unlock" sheet (Figma 24610:53901), the applicant has no tier yet.
class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key, this.subscription = SubscriptionMock.wolt});

  final Subscription subscription;

  /// Figma frame top of the content under the status bar.
  static const _designHeaderTop = 44.0;

  @override
  Widget build(BuildContext context) {
    final sub = subscription;
    final top = MediaQuery.paddingOf(context).top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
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
            label: 'Claim ${sub.name}',
            onPressed: () => SubscriptionLockedSheet.show(context, sub),
          ),
        ),
        body: SingleChildScrollView(
          child: Stack(
            children: [
              // Photo (360px in Figma) darkened at the bottom so the white text reads.
              Positioned(
                top: top - _designHeaderTop,
                left: 0,
                right: 0,
                height: 360,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(sub.image, fit: BoxFit.cover),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Color(0x99000000), Color(0x99000000), Color(0x00FFFFFF)],
                          stops: [0, 0.4044, 0.5577],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: top - _designHeaderTop - 76,
                right: -33,
                child: SvgPicture.asset(
                  'assets/images/home/bg_ellipse.svg',
                  width: 161,
                  height: 161,
                ),
              ),
              SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.xs,
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).maybePop(),
                          child: const SizedBox(
                            width: 40,
                            height: 40,
                            child: Center(child: PmIcon(PmIcons.backWhite, size: 20)),
                          ),
                        ),
                      ),
                    ),
                    _Header(sub: sub),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: _WhatYouGet(benefits: sub.benefits),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: _HowItWorks(steps: sub.steps),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                      child: UnlockSection(title: 'More like this', items: sub.moreLikeThis),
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

/// Logo + name + headline on the photo.
class _Header extends StatelessWidget {
  const _Header({required this.sub});

  final Subscription sub;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, 48, AppSpacing.md, AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Image.asset(sub.logo, width: 56, height: 56),
              const SizedBox(height: AppSpacing.sm),
              Text(
                sub.name,
                style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.white),
              ),
            ],
          ),
          Text(
            sub.headline,
            style: AppTextStyles.headingH4Bold.copyWith(color: AppColors.white, height: 1.3),
          ),
        ],
      ),
    );
  }
}

/// "What you get" card with blue tick rows.
class _WhatYouGet extends StatelessWidget {
  const _WhatYouGet({required this.benefits});

  final List<(String, String)> benefits;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md - 1,
        vertical: AppSpacing.lg - 1,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.grey100),
        boxShadow: AppShadows.detailCard,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'What you get',
            style: AppTextStyles.bodyLargeSemiBold.copyWith(color: AppColors.grey800),
          ),
          for (final (title, text) in benefits) ...[
            const SizedBox(height: AppSpacing.lg),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.blue50,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: const PmIcon(PmIcons.tickBlue, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.grey800),
                      ),
                      Text(
                        text,
                        style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey500),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// "How it works" numbered steps.
class _HowItWorks extends StatelessWidget {
  const _HowItWorks({required this.steps});

  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'How it works',
          style: AppTextStyles.bodyLargeMedium.copyWith(color: AppColors.grey900),
        ),
        for (final (i, step) in steps.indexed) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 20,
                height: 20,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.primary600,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${i + 1}',
                  style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  step,
                  style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
