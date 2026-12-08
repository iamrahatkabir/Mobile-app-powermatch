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

  /// Product details sheet content (only F.C. København exists in Figma).
  final ShopProductDetails? details;
}

class ShopProductDetails {
  const ShopProductDetails({
    required this.title,
    required this.subtitle,
    required this.slides,
    required this.sheetLogo,
    required this.headline,
    required this.bullets,
    required this.description,
    required this.howToRedeem,
  });

  final String title;
  final String subtitle;
  final List<String> slides;
  final String sheetLogo;
  final String headline;
  final List<String> bullets;
  final String description;
  final List<String> howToRedeem;
}

class PowerShopMock {
  static const _img = 'assets/images/shop';

  /// User's PowerPoints balance.
  static const balance = 1670;

  static const categories = ['All', 'Food & Restaurants', 'Tech & Entertainment', 'Transport'];

  static const fck = ShopProduct(
    name: 'F.C. København DK', // Figma card text; sheet title below is longer
    cost: 670,
    cover: '$_img/fck_cover.jpg',
    logo: '$_img/fck_logo.png',
    details: ShopProductDetails(
      title: 'F.C. København DK Gift Card',
      subtitle: '1150 DKK · Celebration',
      slides: ['$_img/fck_cover.jpg', '$_img/fck_slide_2.jpg', '$_img/fck_slide_3.jpg'],
      sheetLogo: '$_img/fck_logo.png',
      headline: 'A gift card for great experiences',
      bullets: [
        'The gift card can be redeemed at billet.fck.dk',
        'The gift card is valid for 12 months',
      ],
      description:
          'Give a gift card for great experiences with F.C. Copenhagen!\n\n'
          "The gift card can i.a. be used for tickets and season tickets for F.C. Copenhagen's "
          'home matches in Telia Parken and at FCK Camp.',
      howToRedeem: [
        'We generate your voucher code instantly.',
        'Log in or create an account at F.C. København Billet.',
        'Select the match, stand, and seats you want.',
        'During checkout, locate the "Use discount code/gift card" field.',
        'Enter your gift card code and apply it.',
      ],
    ),
  );

  /// Big featured card at the top (Figma "safety boots card").
  static const featured = ShopProduct(
    name: 'Silvan DK Gift Card',
    cost: 870,
    cover: '$_img/silvan_featured.jpg',
    tagline: "Til den ivrige gør-det-selv'er",
  );

  /// "More like this" grid (Figma 24539:82376).
  static const products = [
    fck,
    ShopProduct(
      name: 'Spies DK Gift Card',
      cost: 270,
      cover: '$_img/spies_cover.jpg',
      logo: '$_img/spies_logo.png',
    ),
    ShopProduct(
      name: 'Ticketmaster DK Gift Card',
      cost: 670,
      cover: '$_img/ticketmaster_card.jpg',
      coverContain: true,
    ),
    ShopProduct(
      name: 'Spies DK Gift Card',
      cost: 270,
      cover: '$_img/spies_card.jpg',
      coverContain: true,
    ),
    ShopProduct(
      name: 'Fleggaard DK Gift Card',
      cost: 350,
      cover: '$_img/fleggaard_card.png',
      coverContain: true,
    ),
    ShopProduct(
      name: 'Elgiganten DK Gift Card',
      cost: 400,
      cover: '$_img/elgiganten_card.jpg',
      coverContain: true,
    ),
    ShopProduct(
      name: 'Wolt DK Gift Card',
      cost: 230,
      cover: '$_img/wolt_card.png',
      coverContain: true,
    ),
    ShopProduct(
      name: 'Xbox Gift Card',
      cost: 290,
      cover: '$_img/xbox_card.jpg',
      coverContain: true,
    ),
  ];
}
