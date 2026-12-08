import 'package:material_ui/material_ui.dart';

/// PowerMatch color tokens (names match the Figma styles).
class AppColors {
  // Primary (brand yellow)
  static const primary400 = Color(0xFFFBF19E);
  static const primary500 = Color(0xFFF9ED81);
  static const primary600 = Color(0xFFF8E965); // brand
  static const primary700 = Color(0xFFDACA60);

  // Grey
  static const grey25 = Color(0xFFFCFCFD);
  static const grey50 = Color(0xFFF9FAFB);
  static const grey100 = Color(0xFFF2F4F7);
  static const grey200 = Color(0xFFEAECF0);
  static const grey300 = Color(0xFFD0D5DD);
  static const grey400 = Color(0xFF98A2B3);
  static const grey500 = Color(0xFF667085);
  static const grey600 = Color(0xFF475467);
  static const grey700 = Color(0xFF344054);
  static const grey800 = Color(0xFF182230);
  static const grey900 = Color(0xFF101828);

  // Warning
  static const warning50 = Color(0xFFFFFAEB);
  static const warning400 = Color(0xFFFDB022);
  static const warning500 = Color(0xFFF79009);
  static const warning600 = Color(0xFFDC6803);

  // Success
  static const success50 = Color(0xFFECFDF3);
  static const success100 = Color(0xFFDCFAE6);
  static const success200 = Color(0xFFABEFC6);
  static const success400 = Color(0xFF47CD89);
  static const success500 = Color(0xFF17B26A);
  static const success600 = Color(0xFF079455);
  static const success700 = Color(0xFF067647);

  // Error
  static const error25 = Color(0xFFFFFBFA);
  static const error50 = Color(0xFFFEF3F2);
  static const error100 = Color(0xFFFEE4E2);
  static const error200 = Color(0xFFFECDCA);
  static const error400 = Color(0xFFF97066);
  static const error500 = Color(0xFFF04438);
  static const error600 = Color(0xFFD92D20);
  static const error700 = Color(0xFFB42318);

  // Orange
  static const orange50 = Color(0xFFFEF6EE);
  static const orange600 = Color(0xFFE04F16);

  // Blue
  static const blue400 = Color(0xFF53B1FD);
  static const fuchsia400 = Color(0xFFE478FA);
  static const blue700 = Color(0xFF175CD3);

  // Blue light
  static const blueLight50 = Color(0xFFF0F9FF);
  static const blueLight200 = Color(0xFFB9E6FE);
  static const blueLight600 = Color(0xFF0086C9);
  static const blueLight700 = Color(0xFF026AA2);

  // Additional
  static const blueDark = Color(0xFF1C69D5); // Additional/Blue Dark — links

  // Base
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
}

/// Shadows from the Figma effect styles.
class AppShadows {
  /// "Drop Shadow 24px"
  static const dropShadow24 = [
    BoxShadow(
      color: Color(0x1F101828),
      offset: Offset(0, 12),
      blurRadius: 24,
      spreadRadius: -4,
    ),
  ];

  /// Guided tutorial v2 tooltips (no dim behind them, so a stronger shadow).
  static const tooltip = [
    BoxShadow(
      color: Color(0x3D101828),
      offset: Offset(0, 8),
      blurRadius: 24,
      spreadRadius: -2,
    ),
    BoxShadow(color: Color(0x1A101828), offset: Offset(0, 2), blurRadius: 6),
  ];

  /// Job details info card (Figma: drop-shadow 0 12 12 #101828 12%).
  static const detailCard = [
    BoxShadow(color: Color(0x1F101828), offset: Offset(0, 12), blurRadius: 12),
  ];

  /// Bottom navigation bar shadow (points upward).
  static const bottomBar = [
    BoxShadow(color: Color(0x0D000000), offset: Offset(0, -4), blurRadius: 16),
  ];
}
