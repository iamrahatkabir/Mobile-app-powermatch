import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../../components/pm_icon.dart';
import '../../../data/mock/offer_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../offer/widgets/offer_widgets.dart';
import 'job_details_widgets.dart';

/// "Job Offer Details" bottom sheet from "View Schedule" (Figma 15725:67198).
class ViewScheduleSheet extends StatelessWidget {
  const ViewScheduleSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.white,
    barrierColor: const Color(0x33000000), // black 20%
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    clipBehavior: Clip.antiAlias,
    builder: (_) => const ViewScheduleSheet(),
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Stack(
          children: [
            const Positioned(left: 8, top: 8, right: 8, height: 188, child: _HeaderDecoration()),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const _Header(),
                LinedRows(
                  lastLine: false,
                  children: const [
                    // Figma: no fill on this row, so the header grid shows through.
                    DetailInfoRow(info: OfferMock.company, background: null),
                    DetailInfoRow(info: OfferMock.start),
                    DetailInfoRow(info: OfferMock.rate),
                    JobLocationRow(),
                  ],
                ),
                const SizedBox(height: 34), // Figma home-indicator space
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Green glow + faded grid behind the sheet title.
class _HeaderDecoration extends StatelessWidget {
  const _HeaderDecoration();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        alignment: Alignment.topCenter,
        children: [
          // Figma: Success/300 ellipse 168×164 at top -210, layer blur 300.
          Positioned(
            top: -210,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 150, sigmaY: 150, tileMode: TileMode.decal),
              child: Container(
                width: 168,
                height: 164,
                decoration: const BoxDecoration(
                  color: Color(0xFF75E0A7), // Success/300
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Positioned(
            top: -23,
            child: SvgPicture.asset('assets/images/offer/sheet_grid.svg', width: 509, height: 155),
          ),
        ],
      ),
    );
  }
}

/// Featured icon + "Job Offer Details" + round close button.
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: Stack(
        children: [
          Positioned(
            left: 16,
            right: 16,
            top: 8 + 24,
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.success50,
                    shape: BoxShape.circle,
                  ),
                  child: const PmIcon(PmIcons.briefcaseCheck, size: 20),
                ),
                const SizedBox(width: 8),
                Text(
                  'Job Offer Details',
                  style: AppTextStyles.bodyLargeSemiBold.copyWith(color: AppColors.grey900),
                ),
              ],
            ),
          ),
          Positioned(
            top: 16,
            right: 16,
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
