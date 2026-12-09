import 'dart:ui' show ImageFilter;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../data/mock/job_details_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../walkthrough/walkthrough.dart';

/// "Ready for Your Invitation?" bottom sheet from "Confirm Interview"
/// (Figma 24562:85127): date, time, type + "Approve Schedule".
class InterviewInviteSheet extends StatelessWidget {
  const InterviewInviteSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    // Guided tutorial: don't let a scroll drag the sheet closed.
    enableDrag: !Walkthrough.isActive,
    backgroundColor: AppColors.white,
    barrierColor: AppColors.black.withValues(alpha: 0.2),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    clipBehavior: Clip.antiAlias,
    builder: (_) => const WalkPopup(child: InterviewInviteSheet()),
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(padding: EdgeInsets.all(8), child: _Header()),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                _InfoRow(
                  icon: PmIcons.calendar2Small,
                  label: 'Interview Date',
                  value: JobDetailsMock.inviteDate,
                ),
                SizedBox(height: 16),
                _InfoRow(icon: PmIcons.clockSmall, label: 'Time', value: JobDetailsMock.inviteTime),
                SizedBox(height: 16),
                _InfoRow(
                  icon: PmIcons.keyboardOpenSmall,
                  label: 'Type',
                  value: JobDetailsMock.inviteType,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: WalkTarget(
              step: WalkStep.approveSchedule,
              child: PmPillButton(
                label: 'Approve Schedule',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),
          const SizedBox(height: 34), // Figma home-indicator space
        ],
      ),
    );
  }
}

/// Yellow glow + faded grid, featured calendar icon, title, text, close.
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          // Figma: Primary/600 ellipse 168×164 at top -210, layer blur 300.
          Positioned(
            top: -210,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 150, sigmaY: 150, tileMode: TileMode.decal),
              child: Container(
                width: 168,
                height: 164,
                decoration: const BoxDecoration(
                  color: AppColors.primary600,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Positioned(
            top: -23,
            child: SvgPicture.asset(
              'assets/images/interview/sheet_grid.svg',
              width: 509,
              height: 155,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 24, 8, 24),
            child: Column(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.warning50,
                    shape: BoxShape.circle,
                  ),
                  child: const PmIcon(PmIcons.calendar24, size: 24),
                ),
                const SizedBox(height: 8),
                Text(
                  JobDetailsMock.inviteTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyLargeSemiBold.copyWith(color: AppColors.grey900),
                ),
                const SizedBox(height: 4),
                Text(
                  JobDetailsMock.inviteText,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey500),
                ),
              ],
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(color: AppColors.grey100, shape: BoxShape.circle),
                child: const PmIcon(PmIcons.close, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Icon + grey label, value on the right.
class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, required this.value});

  final String icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20,
      child: Row(
        children: [
          PmIcon(icon, size: 16),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey500),
            ),
          ),
          const SizedBox(width: 12),
          Text(value, style: AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.grey800)),
        ],
      ),
    );
  }
}
