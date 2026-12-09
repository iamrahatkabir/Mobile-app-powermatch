import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import '../../components/pm_icon.dart';
import '../../data/mock/powershop_mock.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../walkthrough/walkthrough.dart';
import '../home/widgets/yellow_background.dart';
import 'widgets/product_sheet.dart';
import 'widgets/purchase_done_sheet.dart';
import 'widgets/shop_widgets.dart';

/// PowerShop — gift cards to buy with PowerPoints (Figma 24539:75948).
/// Figma v1 24539:82305: featured card + "More like this" grid.
/// Figma 24610:54084: Amazon featured card, new "More like this" cards; Elgiganten (added
/// first) opens its details sheet (only product with details in Figma).
class PowerShopScreen extends StatefulWidget {
  const PowerShopScreen({super.key, this.openSheet});

  /// Prototype route arguments: open a sheet on arrival.
  static const productArg = 'powershop-product';
  static const purchasedArg = 'powershop-purchased';

  final String? openSheet;

  @override
  State<PowerShopScreen> createState() => _PowerShopScreenState();
}

class _PowerShopScreenState extends State<PowerShopScreen> {
  int _category = 0;

  /// The yellow header scrolls away with the list.
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.openSheet != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (widget.openSheet == PowerShopScreen.purchasedArg) {
          PurchaseDoneSheet.show(context);
        } else {
          _openProduct(PowerShopMock.elgiganten);
        }
      });
    }
  }

  void _openProduct(ShopProduct product) {
    if (product.details == null) return;
    ProductSheet.show(context, product);
  }

  @override
  Widget build(BuildContext context) {
    const products = PowerShopMock.products;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.grey50,
        body: Stack(
          children: [
            AnimatedBuilder(
              animation: _scroll,
              builder: (_, child) => Transform.translate(
                offset: Offset(0, _scroll.hasClients ? -_scroll.offset.clamp(0.0, 213.0) : 0),
                child: child,
              ),
              child: const YellowBackground(
                asset: 'assets/images/shop/bg_color.svg',
                colorHeight: 213,
                designHeaderTop: 44,
              ),
            ),
            SafeArea(
              bottom: false,
              child: ListView(
                controller: _scroll,
                padding: EdgeInsets.only(bottom: 16 + MediaQuery.paddingOf(context).bottom),
                children: [
                  const _TopBar(),
                  const _Title(),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: _SearchField(),
                  ),
                  const SizedBox(height: 12),
                  CategoryChips(
                    categories: PowerShopMock.categories,
                    selected: _category,
                    onSelected: (i) => setState(() => _category = i),
                  ),
                  // Figma: chips pb16, featured pb16, grid p16.
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 16),
                    child: FeaturedProductCard(product: PowerShopMock.featured),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'More like this',
                          style: AppTextStyles.bodyLargeMedium.copyWith(color: AppColors.grey800),
                        ),
                        const SizedBox(height: 12),
                        for (var row = 0; row < products.length; row += 2) ...[
                          if (row > 0) const SizedBox(height: 8),
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                for (var i = row; i < row + 2; i++) ...[
                                  if (i > row) const SizedBox(width: 8),
                                  Expanded(
                                    child: i < products.length
                                        ? WalkTarget(
                                            step: WalkStep.openGiftCard,
                                            enabled: products[i] == PowerShopMock.elgiganten,
                                            child: ProductCard(
                                              product: products[i],
                                              onTap: () => _openProduct(products[i]),
                                            ),
                                          )
                                        : const SizedBox(),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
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

/// Back button + balance badge (Figma "Acc").
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: IconButton(
              padding: EdgeInsets.zero,
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const PmIcon(PmIcons.arrowLeft, size: 20),
            ),
          ),
          const BalanceBadge(points: PowerShopMock.balance),
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PowerShop',
            style: AppTextStyles.bodyXLargeSemiBold.copyWith(color: AppColors.grey800),
          ),
          const SizedBox(height: 4),
          Text(
            'Turn your PowerPoints into real rewards',
            style: AppTextStyles.bodyMediumRegular.copyWith(color: AppColors.grey600),
          ),
        ],
      ),
    );
  }
}

/// "Search voucher" input (Figma "Search bar").
class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    final border = ShadBorder.all(color: AppColors.grey200, radius: BorderRadius.circular(12));
    return ShadInput(
      placeholder: const Text('Search voucher'),
      placeholderStyle: AppTextStyles.bodyLargeRegular.copyWith(color: AppColors.grey400),
      style: AppTextStyles.bodyLargeRegular.copyWith(color: AppColors.grey900),
      leading: const Padding(
        padding: EdgeInsets.only(right: 12),
        child: PmIcon(PmIcons.search, size: 24),
      ),
      // Figma 12 with a 1px inside stroke → minus 1px.
      padding: const EdgeInsets.all(11),
      decoration: ShadDecoration(
        color: AppColors.white,
        border: border,
        focusedBorder: border,
        disableSecondaryBorder: true,
      ),
    );
  }
}
