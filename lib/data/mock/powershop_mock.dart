/// PowerShop mock data (Figma section 24539:75356 "PowerShop - Gift cards").
class ShopProduct {
  const ShopProduct({
    required this.name,
    required this.cost,
    required this.cover,
    this.logo,
    this.coverContain = false,
    this.tagline,
    this.details,
  });

  final String name;

  /// Price in PowerPoints.
  final int cost;
  final String cover;

  /// Round brand logo over the cover; null → product-card image only (Figma v1).
  final String? logo;

  /// Figma shows some covers "contain" instead of "cover".
  final bool coverContain;

  /// Featured card line under the name.
  final String? tagline;

  /// Product details sheet content (only Elgiganten exists in Figma).
  final ShopProductDetails? details;
}

class ShopProductDetails {
  const ShopProductDetails({
    required this.title,
    required this.fromCost,
    required this.slides,
    required this.sheetLogo,
    required this.headline,
    required this.description,
    required this.howToRedeem,
  });

  final String title;

  /// "From [fromCost]" under the title.
  final int fromCost;
  final List<String> slides;
  final String sheetLogo;
  final String headline;
  final String description;
  final List<String> howToRedeem;
}

class PowerShopMock {
  static const _img = 'assets/images/shop';

  /// User's PowerPoints balance.
  static const balance = 1670;

  static const categories = ['All', 'Food & Restaurants', 'Tech & Entertainment', 'Transport'];

  /// The gift card with a details sheet (Figma 24610:54084); first in "More like this".
  static const elgiganten = ShopProduct(
    name: 'Elgiganten',
    cost: 200,
    cover: '$_img/elgiganten_slide.jpg',
    logo: '$_img/elgiganten_logo.png',
    details: ShopProductDetails(
      title: 'Elgiganten DK Gift Card',
      fromCost: 200,
      slides: ['$_img/elgiganten_slide.jpg'],
      sheetLogo: '$_img/elgiganten_logo.png',
      headline: 'Create joy with an Elgiganten gift card',
      description:
          "Elgiganten's stores abound with smart electronics for both men and women. That is "
          'why everyone can benefit from the practical gift card. Discover quality products '
          'from well-known brands for everyone among the impressive selection.',
      // Figma copy as-is.
      howToRedeem: [
        'We generate your voucher code instantly.',
        'Log in or create an account at F.C. København Billet.',
        'Select the match, stand, and seats you want.',
      ],
    ),
  );

  /// Big featured card at the top (Figma "safety boots card").
  static const featured = ShopProduct(
    name: 'Amazon eGift Card | Celebration',
    cost: 870,
    cover: '$_img/amazon_featured.jpg',
    logo: '$_img/amazon_logo.png',
    tagline: 'Gift cards for every occasion from big wins to everyday treats.',
  );

  /// "More like this" grid (Figma 24610:54157), Elgiganten added first.
  static const products = [
    elgiganten,
    ShopProduct(
      name: 'Just Eat',
      cost: 670,
      cover: '$_img/justeat_cover.jpg',
      logo: '$_img/justeat_logo.png',
    ),
    ShopProduct(
      name: 'Starbucks',
      cost: 270,
      cover: '$_img/starbucks_cover.jpg',
      logo: '$_img/starbucks_logo.png',
    ),
    ShopProduct(
      name: 'Apple / App Store',
      cost: 350,
      cover: '$_img/apple_cover.jpg',
      logo: '$_img/apple_logo.png',
    ),
    ShopProduct(
      name: 'Google Play',
      cost: 400,
      cover: '$_img/googleplay_cover.jpg',
      logo: '$_img/googleplay_logo.png',
    ),
    ShopProduct(
      name: 'Circle K / Q8',
      cost: 230,
      cover: '$_img/circlek_cover.jpg',
      logo: '$_img/circlek_logo.jpg',
    ),
    ShopProduct(
      name: 'Xbox',
      cost: 290,
      cover: '$_img/xbox_cover.png',
      logo: '$_img/xbox_logo.png',
    ),
  ];
}
