import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// PowerMatch design system icons (SVGs from Figma). Do not use Lucide.
class PmIcons {
  static const _base = 'assets/icons';
  static const menuBold = '$_base/menu_bold.svg';
  static const briefcase = '$_base/briefcase.svg';
  static const clock = '$_base/clock.svg';
  static const setting2 = '$_base/setting_2.svg';
  static const notification = '$_base/notification.svg';
  static const powercoin = '$_base/powercoin.svg';
  static const arrowIcon = '$_base/arrow_icon.svg';
  static const arrowRight = '$_base/arrow_right.svg';
  static const arrowDown = '$_base/arrow_down.svg';
}

/// Renders a PowerMatch icon at its design size.
class PmIcon extends StatelessWidget {
  const PmIcon(this.asset, {super.key, required this.size});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) =>
      SvgPicture.asset(asset, width: size, height: size);
}
