import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// PowerMatch design system icons (SVGs from Figma). Do not use Lucide.
class PmIcons {
  static const _base = 'assets/icons';
  static const menuBold = '$_base/menu_bold.svg';
  static const menu = '$_base/menu.svg'; // outline, inactive nav
  static const briefcase = '$_base/briefcase.svg';
  static const briefcaseBold = '$_base/briefcase_bold.svg'; // active nav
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
  static const search = '$_base/search.svg';
  static const filter = '$_base/filter.svg';
  static const arrowRightBlue = '$_base/arrow_right_blue.svg';
  static const verify = '$_base/verify.svg';
  static const verify28 = '$_base/verify_28.svg';
  static const back = '$_base/back.svg';
  static const arrowUpSmall = '$_base/arrow_up_small.svg'; // 16, grey600
  static const arrowDownSmall = '$_base/arrow_down_small.svg'; // 16, grey600
  static const arrowDownDark = '$_base/arrow_down_dark.svg'; // 20, grey800
  // Orange job-detail icons
  static const jobLocation = '$_base/job_location.svg';
  static const moneyTime = '$_base/money_time.svg';
  static const briefcaseOrange = '$_base/briefcase_orange.svg';
  static const calendar2 = '$_base/calendar_2.svg';
  static const briefcaseTick = '$_base/briefcase_tick.svg';
  static const location = '$_base/location.svg';
  static const user = '$_base/user.svg';
  static const teacher = '$_base/teacher.svg';
  static const driving = '$_base/driving.svg';
  static const bus = '$_base/bus.svg';
  static const personalcard = '$_base/personalcard.svg';
  static const car = '$_base/car.svg';
  static const moneySend = '$_base/money_send.svg';
  static const people = '$_base/people.svg';
  static const calendarAi = '$_base/calendar_ai.svg'; // black, on yellow circle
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
