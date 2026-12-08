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
  static const sms = '$_base/sms_twotone.svg'; // grey500 (empty field)
  static const smsFilled = '$_base/sms_twotone_filled.svg'; // grey700 (filled field)
  static const lock = '$_base/lock_twotone.svg';
  static const lockFilled = '$_base/lock_twotone_filled.svg';
  static const eye = '$_base/eye.svg';
  static const eyeSlash = '$_base/eye_slash.svg';
  static const google = '$_base/google.svg';
  static const dividerLine = '$_base/divider_line.svg';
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
