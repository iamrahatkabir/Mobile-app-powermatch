import '../../components/pm_icon.dart';

/// Mock data for Home — Applicant, no job (Figma 24610:52765).
class ApplicantHomeMock {
  static const powercoins = '0';

  /// Earned in the guided tutorial (Figma 24858:20804).
  static const powercoinsAfterTutorial = '1000';
  static const _dir = 'assets/images/home/applicant';

  static const tiers = [
    ('Holdspiller', '$_dir/tier_holdspiller.png'),
    ('Stamspiller', '$_dir/tier_stamspiller.png'),
    ('Anfører', 'assets/images/home/anforer_icon.png'),
  ];

  /// "Benefits for Stamspiller" cards.
  static const unlocks = [
    UnlockItem('Wolt+', 'Subscription', '$_dir/unlock_wolt.png', '$_dir/logo_wolt.png'),
    UnlockItem('TV2 Play', 'Subscription', '$_dir/unlock_tv2.png', '$_dir/logo_tv2.png'),
    UnlockItem(
      'Wash World',
      'Subscription',
      '$_dir/unlock_washworld.jpg',
      '$_dir/logo_washworld.png',
    ),
    UnlockItem(
      'Spotify Premium ',
      'Coming soon',
      '$_dir/unlock_spotify.png',
      '$_dir/logo_spotify.png',
    ),
    UnlockItem(
      'Netflix Premium',
      'Coming soon',
      '$_dir/unlock_netflix.png',
      '$_dir/logo_netflix.png',
      darkLogo: true,
      netflixCrop: true,
    ),
    UnlockItem(
      'Circle K',
      'Coming soon',
      '$_dir/unlock_circlek.png',
      '$_dir/logo_circlek.png',
      darkLogo: true,
    ),
  ];

  /// Tier benefits screen (Figma 24561:84159).
  static const tierBenefits = [
    TierBenefits(
      name: 'Holdspiller',
      requirement: 'Start here',
      spriteLeft: -0.3558,
      spriteTop: -0.7913,
      benefits: [
        (PmIcons.tierPointsGold, 'PowerPoints on every hour'),
        (PmIcons.tierShopGold, 'PowerShop access'),
      ],
    ),
    TierBenefits(
      name: 'Stamspiller',
      requirement: 'Requires 300 hrs',
      spriteLeft: -1.70,
      spriteTop: -0.7747,
      benefits: [
        (PmIcons.tierDollarBlue, 'Earn 1.10× points per hour worked'),
        (PmIcons.tierPointsBlue, '500 bonus PowerPoints'),
        (PmIcons.tierGiftBlue, 'Wolt+, TV2 Play & WashWorld etc...'),
        (PmIcons.tierMoneyBlue, 'Salary Swipe'),
        (PmIcons.tierShopBlue, 'Full PowerShop'),
        (PmIcons.tierSpinBlue, 'Spin the wheel & win rewards'),
      ],
    ),
    TierBenefits(
      name: 'Anfører',
      requirement: 'Requires 650 hrs',
      spriteLeft: -3.0873,
      spriteTop: -0.7747,
      highlight: 'Highest Tier 🏆',
      benefits: [
        (PmIcons.tierDollarOrange, 'Earn 1.25× points per hour worked'),
        (PmIcons.tierPointsOrange, '1,000 bonus PowerPoints'),
        (PmIcons.tierGiftOrange, 'Wolt+, TV2 Play & WashWorld etc...'),
        (PmIcons.tierMoneyOrange, 'Salary Swipe'),
        (PmIcons.tierShopOrange, 'Full PowerShop'),
        (PmIcons.tierSpinOrange, 'Spin the wheel & win rewards'),
      ],
    ),
  ];
}

class UnlockItem {
  const UnlockItem(
    this.title,
    this.subtitle,
    this.image,
    this.logo, {
    this.darkLogo = false,
    this.netflixCrop = false,
  });

  final String title;
  final String subtitle;
  final String image;
  final String logo;

  /// Black circle behind the logo.
  final bool darkLogo;

  /// Netflix logo uses a Figma crop instead of filling the circle.
  final bool netflixCrop;
}

class TierBenefits {
  const TierBenefits({
    required this.name,
    required this.requirement,
    required this.spriteLeft,
    required this.spriteTop,
    required this.benefits,
    this.highlight,
  });

  final String name;
  final String requirement;

  /// Crop of this tier's icon in `tier_icons_sprite.png`.
  final double spriteLeft;
  final double spriteTop;
  final List<(String icon, String text)> benefits;
  final String? highlight;
}
