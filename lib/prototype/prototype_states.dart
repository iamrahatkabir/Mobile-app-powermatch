import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../screens/auth/login_screen.dart';

/// PROTOTYPE ONLY — design states the switcher can show.
/// Add a new value here when a new design state arrives from Figma.
enum UserState {
  candidateWithJob('Candidate · Has job'),
  applicantNoJob('Applicant · No job');

  const UserState(this.label);

  final String label;
}

/// Currently selected state. Screens listen to this.
final ValueNotifier<UserState> currentUserState = ValueNotifier(UserState.candidateWithJob);

/// PROTOTYPE ONLY — Jobs screen states (Figma 11278:18289).
enum JobsState {
  profileIncomplete('Profile incomplete'),
  noMatches('No matches'),
  matches('Matches');

  const JobsState(this.label);

  final String label;
}

/// Currently selected Jobs state. The Jobs screen listens to this.
final ValueNotifier<JobsState> currentJobsState = ValueNotifier(JobsState.matches);

/// PROTOTYPE ONLY — screens the switcher can jump to.
enum ScreenJump {
  splash('Splash', AppRoutes.splash),
  loginEmpty('Login · Empty', AppRoutes.login),
  loginFilled('Login · Filled', AppRoutes.login, LoginScreen.prefilledArg),
  home('Home', AppRoutes.home),
  jobs('Jobs', AppRoutes.jobs),
  jobDetailsInterview('Job details · Interview', AppRoutes.jobDetails);

  const ScreenJump(this.label, this.route, [this.argument]);

  final String label;
  final String route;
  final Object? argument;

  void go() => appNavigatorKey.currentState
      ?.pushNamedAndRemoveUntil(route, (_) => false, arguments: argument);
}
