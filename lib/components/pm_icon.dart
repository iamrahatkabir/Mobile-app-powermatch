import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// PowerMatch design system icons (SVGs from Figma). Do not use Lucide.
class PmIcons {
  static const _base = 'assets/icons';
  static const arrowRightOrange = '$_base/arrow_right_orange.svg'; // 20, orange500
  static const arrowRight14 = '$_base/arrow_right_14.svg'; // 14, grey500
  static const arrowCoin = '$_base/arrow_coin.svg'; // 12, warning600 (coin badge)
  static const xClose = '$_base/x_close.svg'; // 20, grey700
  static const backWhite = '$_base/back_white.svg'; // 20, white (on photos)
  static const tickBlue = '$_base/tick_blue.svg'; // 20, blue500
  // Tier benefits list (gold = Holdspiller, blue = Stamspiller, orange = Anfører)
  static const tierPointsGold = '$_base/tier_points_gold.svg';
  static const tierShopGold = '$_base/tier_shop_gold.svg';
  static const tierDollarBlue = '$_base/tier_dollar_blue.svg';
  static const tierPointsBlue = '$_base/tier_points_blue.svg';
  static const tierGiftBlue = '$_base/tier_gift_blue.svg';
  static const tierMoneyBlue = '$_base/tier_money_blue.svg';
  static const tierShopBlue = '$_base/tier_shop_blue.svg';
  static const tierSpinBlue = '$_base/tier_spin_blue.svg';
  static const tierDollarOrange = '$_base/tier_dollar_orange.svg';
  static const tierPointsOrange = '$_base/tier_points_orange.svg';
  static const tierGiftOrange = '$_base/tier_gift_orange.svg';
  static const tierMoneyOrange = '$_base/tier_money_orange.svg';
  static const tierShopOrange = '$_base/tier_shop_orange.svg';
  static const tierSpinOrange = '$_base/tier_spin_orange.svg';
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

  // Interview invitation sheet (Figma 24562:85127).
  static const calendar24 = '$_base/calendar_24.svg'; // 24, black (featured icon)
  static const calendar2Small = '$_base/calendar_2_16.svg'; // 16, grey500
  static const clockSmall = '$_base/clock_16.svg'; // 16, grey500
  static const keyboardOpenSmall = '$_base/keyboard_open_16.svg'; // 16, grey500

  // Job offer & contract flow (Figma 15725:68362).
  static const buildings = '$_base/buildings.svg'; // orange
  static const clockOrange = '$_base/clock_orange.svg';
  static const smsOrange = '$_base/sms_orange.svg';
  static const call = '$_base/call.svg'; // orange
  static const callCalling = '$_base/call_calling.svg'; // 14, grey600
  static const arrowTopRight = '$_base/arrow_top_right.svg'; // 16, blue dark
  static const arrowRight24 = '$_base/arrow_right_24.svg'; // 24, grey600
  static const circle24 = '$_base/circle_24.svg'; // 24, grey400 (step to do)
  static const tickCircleGreen = '$_base/tick_circle_green.svg'; // 24, success500 (step done)
  static const arrowRight20 = '$_base/arrow_right_20.svg'; // 20, grey800 (buttons)
  static const download = '$_base/download.svg'; // grey700
  static const tickCircleWhite = '$_base/tick_circle_white.svg';
  static const closeWhite = '$_base/close_white.svg';
  static const close = '$_base/close.svg'; // grey800

  // Interview chat (iconsax send-2, paperclip-2).
  static const send2 = '$_base/send_2.svg'; // 24, grey500
  static const paperclip2 = '$_base/paperclip_2.svg'; // 24, grey400
  static const building03 = '$_base/building_03.svg'; // 20, grey700 (DS building)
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
