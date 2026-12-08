import 'package:material_ui/material_ui.dart';

/// Mock data for the Home screen (values from the Figma design).
class HomeMock {
  static const userName = 'Anders Sørensen';
  static const avatar = 'assets/images/home/avatar.png';
  static const powercoins = '1,670';
  static const hasUnreadNotifications = true;

  // Applicant (no job)
  static const applicantWeekRange = '26 Feb 2024 - 3 Mar 2024';

  // Tier
  static const currentTier = 'Stamspiller';
  static const nextTier = 'Anfører';
  static const hoursToNextTier = 225;
  static const tierProgress = 191 / 252; // progress bar fill from design

  // Week
  static const weekNumber = 34;
  static const hoursWorked = '30 hrs';
  static const earnings = '3200 DKK';

  // Logo placement inside the 38px circle = Figma crop of each logo.
  static const benefits = [
    Benefit(
      title: 'Netflix Premium',
      subtitle: 'Subscription',
      image: 'assets/images/home/benefit_netflix.jpg',
      logo: 'assets/images/home/logo_netflix.png',
      logoBackground: Color(0xFF000000),
      logoInsets: EdgeInsets.fromLTRB(-7, 2, -6, 2),
    ),
    Benefit(
      title: 'Tinder Gold',
      subtitle: 'Subscription',
      image: 'assets/images/home/benefit_tinder.jpg',
      logo: 'assets/images/home/logo_tinder.jpg',
      logoInsets: EdgeInsets.fromLTRB(-8.62, -2.91, -10.53, -1),
    ),
    Benefit(
      title: 'Spotify Premium',
      subtitle: 'Subscription',
      image: 'assets/images/home/benefit_spotify.jpg',
      logo: 'assets/images/home/logo_spotify.png',
      logoInsets: EdgeInsets.zero,
    ),
    Benefit(
      title: 'Youtube Premium',
      subtitle: 'Subscription',
      image: 'assets/images/home/benefit_youtube.jpg',
      logo: 'assets/images/home/logo_youtube.png',
      logoSize: Size(28, 6),
    ),
  ];
}

class Benefit {
  const Benefit({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.logo,
    this.logoBackground = const Color(0xFFFFFFFF),
    this.logoInsets,
    this.logoSize,
  });

  final String title;
  final String subtitle;
  final String image;
  final String logo;
  final Color logoBackground;

  /// Logo fills the circle with these insets (negative = zoomed in)...
  final EdgeInsets? logoInsets;

  /// ...or sits centered at this fixed size.
  final Size? logoSize;
}
