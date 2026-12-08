import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../app_routes.dart';
import '../../components/pm_icon.dart';
import '../../components/pm_pill_button.dart';
import '../../data/mock/offer_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../walkthrough/walkthrough.dart';
import '../jobs/job_details_screen.dart';
import '../jobs/widgets/job_details_widgets.dart';
import 'widgets/offer_widgets.dart';

/// Step 4 of 4 — "Candidate Hired" (Figma 15725:56003).
/// "Start Earning" opens the job details in the Offer Accepted state with a toast.
class HiredScreen extends StatelessWidget {
  const HiredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        extendBody: true,
        bottomNavigationBar: OfferBottomAction(
          child: WalkTarget(
            step: WalkStep.startEarning,
            child: PmPillButton(
              label: 'Start Earning',
              onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.jobDetails,
                (route) => route.isFirst,
                arguments: const JobDetailsArgs(
                  JobDetailsVariant.offerAccepted,
                  showToast: true,
                  showReward: true,
                ),
              ),
            ),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Figma title is "Submit Info" on this step too.
            const OfferTopBar(title: 'Submit Info'),
            const OfferStepper(label: 'Company & Job Info', step: 4),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 96),
                children: const [
                  _HiredTitle(),
                  LinedRows(
                    children: [
                      DetailInfoRow(info: OfferMock.company),
                      DetailInfoRow(info: OfferMock.start),
                      _CountdownRow(),
                      JobLocationRow(),
                      ContactPersonRow(),
                    ],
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

/// "You're Hired, Mark! / Welcome to The Crew." with a yellow marker stroke behind "Hired".
class _HiredTitle extends StatelessWidget {
  const _HiredTitle();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Center(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Figma: 55.9×25 box at left 101.5 / top 11, vector rotated 12.02°.
            // SVG is 66.2×26 incl. stroke bleed; place it around the same centre.
            Positioned(
              left: 101.5 + 55.917 / 2 - 66.1965 / 2,
              top: 11 + 24.96 / 2 - 25.9774 / 2,
              child: Transform.rotate(
                angle: 12.02 * math.pi / 180,
                child: SvgPicture.asset(
                  'assets/images/offer/hired_highlight.svg',
                  width: 66.1965,
                  height: 25.9774,
                ),
              ),
            ),
            Column(
              children: [
                Text(
                  'You’re Hired, ${OfferMock.hiredName}!',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.headingH4,
                ),
                Text(
                  'Welcome to The Crew.',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.headingH4,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// "First Day Starts In" + DAYS / HRS / MIN / SEC boxes.
class _CountdownRow extends StatelessWidget {
  const _CountdownRow();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        children: [
          const OrangeIconTile(icon: PmIcons.clockOrange),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'First Day Starts In',
                      style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey600),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    for (final (i, (value, unit)) in OfferMock.countdown.indexed) ...[
                      if (i > 0) const SizedBox(width: 8),
                      Expanded(
                        child: _CountdownBox(value: value, unit: unit),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CountdownBox extends StatelessWidget {
  const _CountdownBox({required this.value, required this.unit});

  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5), // 14/6 minus stroke
      decoration: BoxDecoration(
        color: AppColors.grey25,
        border: Border.all(color: AppColors.grey200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(value, style: AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.grey700)),
          Text(unit, style: AppTextStyles.bodySmallRegular.copyWith(color: AppColors.grey500)),
        ],
      ),
    );
  }
}
