import 'package:material_ui/material_ui.dart' show Color;

import '../../app_routes.dart';
import '../../components/pm_icon.dart';
import '../../screens/jobs/job_details_screen.dart';
import '../../theme/app_colors.dart';
import '../../walkthrough/walkthrough.dart';

/// Part of a notification message; [bold] parts are darker Medium text.
class MessagePart {
  const MessagePart(this.text, {this.bold = false});

  final String text;
  final bool bold;
}

/// One notification row.
class AppNotification {
  const AppNotification({
    required this.icon,
    required this.iconBackground,
    required this.title,
    required this.time,
    required this.message,
    this.action,
    this.actionRoute,
    this.actionArgument,
    this.walkStep,
    this.isRead = false,
  });

  final String icon;
  final Color iconBackground;
  final String title;
  final String time;
  final List<MessagePart> message;

  /// Blue text button under the message, e.g. "View Offer".
  final String? action;

  /// Screen the action opens (null = no action in the prototype yet).
  final String? actionRoute;
  final Object? actionArgument;

  /// Guided tutorial step that taps the action (only this one shows then).
  final WalkStep? walkStep;

  /// Read notifications show their text at 50% opacity.
  final bool isRead;
}

/// Mock values for "Notifications" (Figma 15925:20909).
class NotificationsMock {
  static const items = [
    AppNotification(
      icon: PmIcons.notifBriefcase,
      iconBackground: AppColors.blueLight50,
      title: 'You’ve got a job offer!',
      time: '2 mins ago',
      message: [MessagePart('Reno Power APS wants to hire you.')],
      action: 'View Offer',
      actionRoute: AppRoutes.jobDetails,
      actionArgument: JobDetailsArgs(JobDetailsVariant.offer),
      walkStep: WalkStep.viewOffer,
    ),
    AppNotification(
      icon: PmIcons.notifBriefcase,
      iconBackground: AppColors.blueLight50,
      title: 'Interview invitation',
      time: '5 mins ago',
      message: [MessagePart('Reno Power APS invited you to a phone call interview.')],
      action: 'View Interview',
      actionRoute: AppRoutes.jobDetails,
      actionArgument: JobDetailsArgs(JobDetailsVariant.interview),
      walkStep: WalkStep.viewInterview,
    ),
    AppNotification(
      icon: PmIcons.notifTimerPause,
      iconBackground: AppColors.error100,
      title: 'Hours Rejected',
      time: '2 mins ago',
      message: [MessagePart('Powermatch rejected '), MessagePart('12hours', bold: true)],
      action: 'Update Timesheet',
    ),
    AppNotification(
      icon: PmIcons.notifClockCheck,
      iconBackground: AppColors.success100,
      title: 'Hours Approved',
      time: '2 mins ago',
      message: [MessagePart('Powermatch approved '), MessagePart('18hours', bold: true)],
      action: 'Check Timesheet',
      isRead: true,
    ),
    AppNotification(
      icon: PmIcons.notifCalendarRemoveRed,
      iconBackground: AppColors.error100,
      title: 'Leave Rejected',
      time: '2 mins ago',
      message: [
        MessagePart('Powermatch rejected your ‘'),
        MessagePart('Ferie', bold: true),
        MessagePart('’ leave for  '),
        MessagePart('2days.', bold: true),
      ],
    ),
    AppNotification(
      icon: PmIcons.notifCalendarRemoveGreen,
      iconBackground: AppColors.success100,
      title: 'Leave Approved',
      time: '2 mins ago',
      message: [
        MessagePart('Powermatch approved your ‘'),
        MessagePart('Ferie', bold: true),
        MessagePart('’ leave for '),
        MessagePart('2days', bold: true),
      ],
      isRead: true,
    ),
    AppNotification(
      icon: PmIcons.notifTimer,
      iconBackground: AppColors.grey100,
      title: 'Remember to report hours',
      time: '2 mins ago',
      message: [MessagePart('Remember to enter your hours for the day.')],
      isRead: true,
    ),
  ];
}
