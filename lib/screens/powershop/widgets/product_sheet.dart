import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../../../components/pm_icon.dart';
import '../../../components/pm_pill_button.dart';
import '../../../data/mock/powershop_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';
import '../../../walkthrough/walkthrough.dart';
import 'purchase_done_sheet.dart';
import 'shop_widgets.dart';

/// Gift card details bottom sheet (Figma 24539:76300; slider 24539:77097; scrolled 24539:77815).
/// Content scrolls ("How to Redeem" below); "Purchase gift card" stays pinned.
class ProductSheet extends StatelessWidget {
  const ProductSheet({super.key, required this.product});

  final ShopProduct product;

  static Future<void> show(BuildContext context, ShopProduct product) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      // Guided tutorial: don't let a scroll drag the sheet closed.
      enableDrag: !Walkthrough.isActive,
      useSafeArea: false,
      clipBehavior: Clip.antiAlias,
      backgroundColor: AppColors.white,
      barrierColor: AppColors.black.withValues(alpha: 0.2),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => ProductSheet(product: product),
    );
  }

  void _purchase(BuildContext context) {
    final navigator = Navigator.of(context);
    final shopContext = navigator.context;
    navigator.pop();
    PurchaseDoneSheet.show(shopContext);
  }

  @override
  Widget build(BuildContext context) {
    final d = product.details!;
    final media = MediaQuery.of(context);
    // Figma: sheet top 65px in an 812 frame (44 status bar + 21).
    final height = media.size.height - media.padding.top - 21;
    final body = AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600);
    return SizedBox(
      height: height,
      child: Column(
        children: [
          Expanded(
            // Explicit clip: on web the scrolled images could paint above the sheet.
            child: ClipRect(
              child: ListView(
                padding: const EdgeInsets.only(top: 8),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: _ImageSlider(slides: d.slides, logo: d.sheetLogo),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          d.title,
                          style: AppTextStyles.bodyLargeSemiBold.copyWith(color: AppColors.grey800),
                        ),
                        Text(
                          d.subtitle,
                          style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey500),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: _CostCard(cost: product.cost),
                  ),
                  // Headline + bullets.
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          d.headline,
                          style: AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.grey800),
                        ),
                        const SizedBox(height: 4),
                        for (final b in d.bullets)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 21,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 7),
                                  child: Text('•', style: body),
                                ),
                              ),
                              Expanded(child: Text(b, style: body)),
                            ],
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(d.description, style: body),
                        const SizedBox(height: 8),
                        // No notice content in Figma yet — static.
                        Row(
                          children: [
                            Text(
                              'See notice',
                              style: AppTextStyles.bodyMediumRegular.copyWith(
                                color: AppColors.grey500,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const PmIcon(PmIcons.arrowDownDark, size: 20),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: _HowToRedeem(steps: d.howToRedeem),
                  ),
                ],
              ),
            ),
          ),
          Container(
            color: AppColors.white,
            padding: EdgeInsets.fromLTRB(16, 16, 16, 1 + media.padding.bottom),
            child: WalkTarget(
              step: WalkStep.purchase,
              child: PmPillButton(label: 'Purchase gift card', onPressed: () => _purchase(context)),
            ),
          ),
          if (media.padding.bottom == 0) const SizedBox(height: 15),
        ],
      ),
    );
  }
}

/// 359×200 swipeable images with close button, brand logo and page dots.
class _ImageSlider extends StatefulWidget {
  const _ImageSlider({required this.slides, required this.logo});

  final List<String> slides;
  final String logo;

  @override
  State<_ImageSlider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<_ImageSlider> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        height: 200,
        child: Stack(
          children: [
            // Mouse drag too, so the slider swipes in the web prototype.
            PageView(
              scrollBehavior: const MaterialScrollBehavior().copyWith(
                dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse},
              ),
              onPageChanged: (i) => setState(() => _page = i),
              children: [for (final s in widget.slides) Image.asset(s, fit: BoxFit.cover)],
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
            Positioned(
              left: 16,
              top: 120,
              child: ClipOval(
                child: Image.asset(widget.logo, width: 64, height: 64, fit: BoxFit.cover),
              ),
            ),
            // Figma "image slide symbol": 6px dots, gap 4, active white.
            Positioned(
              right: 16,
              bottom: 16,
              child: Row(
                children: [
                  for (var i = 0; i < widget.slides.length; i++) ...[
                    if (i > 0) const SizedBox(width: 4),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i == _page ? AppColors.white : AppColors.grey400,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Cost + balance after claim.
class _CostCard extends StatelessWidget {
  const _CostCard({required this.cost});

  final int cost;

  @override
  Widget build(BuildContext context) {
    final label = AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600);
    Widget row(String text, int points) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      child: Row(
        children: [
          Expanded(child: Text(text, style: label)),
          PointsAmount(points),
        ],
      ),
    );
    return Container(
      decoration: BoxDecoration(
        color: AppColors.grey50,
        border: Border.all(color: AppColors.grey100),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          row('Cost', cost),
          const Divider(height: 1, thickness: 1, color: AppColors.grey200),
          row('Balance after claim', PowerShopMock.balance - cost),
        ],
      ),
    );
  }
}

/// Numbered yellow steps.
class _HowToRedeem extends StatelessWidget {
  const _HowToRedeem({required this.steps});

  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    final body = AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'How to Redeem',
          style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey900),
        ),
        for (final (i, s) in steps.indexed) ...[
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
                  style: AppTextStyles.bodySmallMedium.copyWith(color: AppColors.grey600),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(s, style: body)),
            ],
          ),
        ],
      ],
    );
  }
}
