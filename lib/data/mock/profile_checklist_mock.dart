import 'package:flutter/foundation.dart';

/// One step of the profile checklist.
class ProfileStep {
  const ProfileStep({required this.title, required this.doneTitle, required this.text});

  final String title;

  /// Title once the step is done.
  final String doneTitle;
  final String text;
}

/// Mock values for the profile checklist (Figma 24963:56114).
class ProfileChecklistMock {
  /// PowerPoints for each step.
  static const stepPoints = 50;

  static const steps = [
    ProfileStep(
      title: 'Add a profile photo',
      doneTitle: 'Added a profile photo',
      text: 'Make pro level profile',
    ),
    ProfileStep(
      title: 'Add intro video',
      doneTitle: 'Added intro video',
      text: 'Quick 15-second clip',
    ),
    ProfileStep(
      title: 'Add your education',
      doneTitle: 'Added your education',
      text: 'Trade school',
    ),
    ProfileStep(
      title: 'Add a course',
      doneTitle: 'Added a course',
      text: 'Safety courses, workshop etc.',
    ),
    ProfileStep(
      title: 'Add a reference',
      doneTitle: 'Added a reference',
      text: 'A past boss who can vouch for you',
    ),
  ];

  static int get totalPoints => steps.length * stepPoints;

  /// Steps the user has done (prototype state).
  static final done = ValueNotifier<Set<ProfileStep>>({});

  static bool get allDone => done.value.length == steps.length;
}
