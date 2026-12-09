import 'package:material_ui/material_ui.dart';

import '../../../components/pm_icon.dart';
import '../../../data/mock/powershop_mock.dart';
import '../../../theme/app_colors.dart';
import '../../../theme/app_text_styles.dart';

/// 1670 → "1,670".
String formatPoints(int value) {
  final digits = value.abs().toString();
  final buffer = StringBuffer(value < 0 ? '-' : '');
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

/// Coin + orange amount (Figma "powerpoints").
class PointsAmount extends StatelessWidget {
  const PointsAmount(this.points, {super.key, this.coinSize = 16});

  final int points;
  final double coinSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        PmIcon(PmIcons.powercoin, size: coinSize),
        const SizedBox(width: 2),
        Text(
          formatPoints(points),
          style: AppTextStyles.bodySmallSemiBold.copyWith(color: AppColors.warning600),
        ),
      ],
    );
  }
}

/// Balance pill in the top bar (Figma "Badge": warning50, primary700 border).
class BalanceBadge extends StatelessWidget {
  const BalanceBadge({super.key, required this.points});

  final int points;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(1, 1, 3, 1), // 2/4 minus 1px stroke
      decoration: BoxDecoration(
        color: AppColors.warning50,
        border: Border.all(color: AppColors.primary700),
        borderRadius: BorderRadius.circular(16),
      ),
      child: PointsAmount(points, coinSize: 17),
    );
  }
}

/// Category chips, scrolling sideways (Figma "tabs").
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.categories,
    required this.selected,
    required this.onSelected,
  });

  final List<String> categories;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          for (final (i, label) in categories.indexed) ...[
            if (i > 0) const SizedBox(width: 8),
            GestureDetector(
              onTap: () => onSelected(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: i == selected ? AppColors.primary600 : AppColors.grey100,
                  borderRadius: BorderRadius.circular(56),
                ),
                child: Text(
                  label,
                  style: AppTextStyles.bodySmallMedium.copyWith(color: AppColors.grey800),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Round brand logo with a grey100 ring.
class ShopLogo extends StatelessWidget {
  const ShopLogo(this.asset, {super.key, this.size = 40});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.grey100),
      ),
      child: Image.asset(asset, fit: BoxFit.cover),
    );
  }
}

/// Gift card tile (Figma "reward"): cover, optional logo overlapping it, name, cost.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, this.onTap});

  final ShopProduct product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.grey100),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            SizedBox(
              height: 100,
              width: double.infinity,
              child: Image.asset(
                product.cover,
                fit: product.coverContain ? BoxFit.contain : BoxFit.cover,
              ),
            ),
            Padding(
              // With logo: it overlaps the cover by 24px (Figma: image mb -24).
              // Without: text starts 8px under the cover. (−1px border.)
              padding: EdgeInsets.fromLTRB(
                7,
                product.logo != null ? 100 - 24 - 1 : 100 + 8 - 1,
                7,
                7,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (product.logo != null) ShopLogo(product.logo!),
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodyMediumMedium.copyWith(color: AppColors.grey800),
                  ),
                  PointsAmount(product.cost),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Big featured gift card (Figma 24610:54131): 400px photo, dark gradient, brand logo
/// top-left, cost badge, name and tagline.
class FeaturedProductCard extends StatelessWidget {
  const FeaturedProductCard({super.key, required this.product, this.onTap});

  final ShopProduct product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: 400,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(product.cover, fit: BoxFit.cover),
              // Figma: black 80% up to 36.7% from the bottom → 48% at 56.5%.
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [Color(0xCC000000), Color(0xCC000000), Color(0x7A000000)],
                    stops: [0, 0.36725, 0.565],
                  ),
                ),
              ),
              if (product.logo != null)
                Positioned(left: 16, top: 16, child: ShopLogo(product.logo!)),
              Positioned(
                left: 16,
                right: 16 + 12,
                bottom: 32,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BalanceBadge(points: product.cost),
                    const SizedBox(height: 4),
                    Text(
                      product.name,
                      style: AppTextStyles.headingH4Bold.copyWith(color: AppColors.white),
                    ),
                    if (product.tagline != null)
                      Text(
                        product.tagline!,
                        style: AppTextStyles.textSmRegular.copyWith(color: AppColors.grey200),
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
