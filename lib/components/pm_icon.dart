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
  // Notification icons (16px, coloured)
  static const notifBriefcase = '$_base/notif_briefcase.svg';
  static const notifTimerPause = '$_base/notif_timer_pause.svg';
  static const notifClockCheck = '$_base/notif_clock_check.svg';
  static const notifCalendarRemoveRed = '$_base/notif_calendar_remove_red.svg';
  static const notifCalendarRemoveGreen = '$_base/notif_calendar_remove_green.svg';
  static const notifTimer = '$_base/notif_timer.svg';
  static const calendarAi = '$_base/calendar_ai.svg'; // black, on yellow circle

  // Job offer & contract flow (Figma 15725:68362).
  static const buildings = '$_base/buildings.svg'; // orange
  static const clockOrange = '$_base/clock_orange.svg';
  static const smsOrange = '$_base/sms_orange.svg';
  static const call = '$_base/call.svg'; // orange
  static const callCalling = '$_base/call_calling.svg'; // 14, grey600
  static const arrowTopRight = '$_base/arrow_top_right.svg'; // 16, blue dark
  static const arrowRight20 = '$_base/arrow_right_20.svg'; // 20, grey800 (buttons)
  static const download = '$_base/download.svg'; // grey700
  static const tickCircleWhite = '$_base/tick_circle_white.svg';
  static const closeWhite = '$_base/close_white.svg';
  static const close = '$_base/close.svg'; // grey800
  static const searchNormal = '$_base/search_normal.svg'; // 20, grey500
  static const arrowLeft = '$_base/arrow_left.svg'; // 20, grey800
  static const check30 = '$_base/check_30.svg'; // 30, white
  static const wallet = '$_base/wallet.svg'; // 20, black
  static const briefcaseCheck = '$_base/briefcase_check.svg'; // black, sheet header
  static const briefcaseAi = '$_base/briefcase_ai.svg'; // black, on yellow circle
}

/// Renders a PowerMatch icon at its design size.
class PmIcon extends StatelessWidget {
  const PmIcon(this.asset, {super.key, required this.size});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(asset, width: size, height: size);
}
