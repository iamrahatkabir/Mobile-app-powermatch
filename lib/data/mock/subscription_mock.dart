import 'applicant_home_mock.dart';

/// Mock data for the subscription benefit page (Figma section 24610:53478).
class SubscriptionMock {
  static const _dir = 'assets/images/home/applicant';
  static const _sub = 'assets/images/subscription';

  static const wolt = Subscription(
    name: 'Wolt+',
    logo: '$_sub/wolt_logo.png',
    logoGlow: '$_sub/wolt_logo_glow.png',
    image: '$_dir/unlock_wolt.png',
    headline: 'Free delivery on everything you crave',
    benefits: [
      ('Free delivery', 'No delivery fees on your orders.'),
      ('Exclusive discounts', 'Lower prices on partner restaurants.'),
      ('Member-only offers', 'Deals just for Wolt+ members.'),
      ('Partner perks', 'Extra rewards from Wolt partners.'),
    ],
    steps: [
      'Tap Claim Wolt+ below to activate your free monthly subscription.',
      "Your code lands in My Rewards right away, we'll email it to you too.",
      'Open the Wolt app, enter your code, and your Wolt+ starts.',
    ],
    lockedTitle: 'Reach Stamspiller to unlock',
    lockedText:
        'Get a job through PowerMatch, work your way to Stamspiller, and enjoy Wolt+ on us.',
    moreLikeThis: [
      UnlockItem('TV2 Play', 'Locked · Anfører', '$_dir/unlock_tv2.png', '$_dir/logo_tv2.png'),
      UnlockItem(
        'Wash World',
        'Locked · Anfører',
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
    ],
  );
}

class Subscription {
  const Subscription({
    required this.name,
    required this.logo,
    required this.logoGlow,
    required this.image,
    required this.headline,
    required this.benefits,
    required this.steps,
    required this.lockedTitle,
    required this.lockedText,
    required this.moreLikeThis,
  });

  final String name;

  /// 56px round logo on the page header.
  final String logo;

  /// 100px logo with its shadow, for the locked sheet (140px image incl. shadow).
  final String logoGlow;

  /// Header photo.
  final String image;
  final String headline;

  /// "What you get": (title, text).
  final List<(String, String)> benefits;

  /// "How it works" steps.
  final List<String> steps;

  /// Sheet shown on Claim when the tier isn't reached yet.
  final String lockedTitle;
  final String lockedText;
  final List<UnlockItem> moreLikeThis;
}
