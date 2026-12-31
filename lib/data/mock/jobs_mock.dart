import 'package:flutter/foundation.dart';

/// Where the candidate is with a job.
enum JobStatus { none, interview, offer, rejected }

/// One job match card.
class JobMatch {
  const JobMatch({
    required this.title,
    required this.skills,
    required this.city,
    required this.salary,
    required this.matchPercent,
    this.isNew = false,
    this.status = JobStatus.none,
    this.rejectReason,
    this.distanceKm,
  });

  final String title;
  final String skills;
  final String city;
  final String salary;
  final int matchPercent;
  final bool isNew;
  final JobStatus status;
  final String? rejectReason;

  /// Distance from the user's home (from their profile).
  final int? distanceKm;

  /// Number of matching skills: "Renovering, Tilbygninger, +2" → 4.
  int get skillCount => skills
      .split(', ')
      .fold(0, (sum, skill) => sum + (skill.startsWith('+') ? int.parse(skill.substring(1)) : 1));
}

/// Mock values for the Jobs screens (Figma 11278:18289).
class JobsMock {
  static const profileCompletion = 80; // ring asset is drawn at 80%

  /// Titles of jobs the candidate requested an interview for (prototype state, shared by
  /// the job list and Job details).
  static final interviewRequested = ValueNotifier<Set<String>>({});

  /// The user has opened a job and gone back (new user version D: shows the bottom bar).
  static final jobDetailsVisited = ValueNotifier(false);

  static void setInterviewRequested(String title, bool value) => interviewRequested.value = value
      ? {...interviewRequested.value, title}
      : ({...interviewRequested.value}..remove(title));

  /// Guided tutorial sample jobs (first login). The first one is the job to open;
  /// it matches Job details (Carpenter, Copenhagen, 290 DKK).
  static const tutorialJob = JobMatch(
    title: 'Carpenter',
    skills: 'Renovering, Tilbygninger, +2',
    city: 'Copenhagen',
    salary: 'DKK 290',
    matchPercent: 96,
    isNew: true,
    distanceKm: 6,
  );

  static const tutorialMatches = [
    tutorialJob,
    JobMatch(
      title: 'Tagarbejde',
      skills: 'Gulvreparation og udskiftning',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 82,
    ),
    JobMatch(
      title: 'Gipsarbejde',
      skills: 'Beklædning, Gipsarbejde',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 74,
    ),
  ];

  /// New user's first job matches (no interviews or offers yet), best match first.
  static const newUserMatches = [
    tutorialJob,
    JobMatch(
      title: 'Spjæld og Service',
      skills: 'Gulvreparation og udskiftning, +2',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 89,
      distanceKm: 9,
      isNew: true,
    ),
    JobMatch(
      title: 'Tagarbejde',
      skills: 'Gulvreparation og udskiftning',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 82,
      distanceKm: 4,
    ),
    JobMatch(
      title: 'Tilbygninger',
      skills: 'Beklædning',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 80,
      distanceKm: 12,
    ),
    JobMatch(
      title: 'Gipsarbejde',
      skills: 'Beklædning, Gipsarbejde',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 74,
      distanceKm: 7,
    ),
    JobMatch(
      title: 'Renovering',
      skills: 'Beklædning, Gipsarbejde, +1',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 72,
      distanceKm: 15,
    ),
  ];

  /// New user version B: the same jobs plus two, so the request limit can be reached.
  static final newUserPushMatches = [
    ...newUserMatches,
    const JobMatch(
      title: 'Nybyg',
      skills: 'Gulvreparation og udskiftning, +2',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 86,
      distanceKm: 8,
    ),
    const JobMatch(
      title: 'Gulvarbejde',
      skills: 'Gulvreparation og udskiftning, +1',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 84,
      distanceKm: 11,
    ),
  ]..sort((a, b) => b.matchPercent.compareTo(a.matchPercent));

  /// Interview requests a user can have waiting at the same time (version B). One comes
  /// back when the company accepts or rejects it, or after [requestDays] without an answer.
  static const requestLimit = 5;
  static const requestDays = 5;

  static int get requestsLeft =>
      (requestLimit - interviewRequested.value.length).clamp(0, requestLimit);

  /// Weekday the first request comes back. Mock: all requests were sent today.
  static String get nextRequestDay {
    const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    final now = DateTime.now();
    return days[DateTime(now.year, now.month, now.day + requestDays).weekday - 1];
  }

  /// Lowest match score that gets a Request Interview button (new user version B).
  static const minRequestMatch = 80;

  /// New user's jobs not requested yet, best match first.
  static List<JobMatch> get openNewUserMatches => [
    for (final job in newUserPushMatches)
      if (!interviewRequested.value.contains(job.title)) job,
  ];

  static const matches = [
    // No badge yet → can request an interview (top of list, as asked).
    JobMatch(
      title: 'Gipsarbejde',
      skills: 'Beklædning, Gipsarbejde',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 65,
    ),
    JobMatch(
      title: 'Spjæld og Service',
      skills: 'Gulvreparation og udskiftning, +2',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 89,
      isNew: true,
      status: JobStatus.offer,
    ),
    JobMatch(
      title: 'Tilbygninger',
      skills: 'Beklædning',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 80,
      isNew: true,
      status: JobStatus.interview,
    ),
    JobMatch(
      title: 'Renovering',
      skills: 'Beklædning, Gipsarbejde, +1',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 72,
      status: JobStatus.interview,
    ),
    JobMatch(
      title: 'Nybyg',
      skills: 'Gulvreparation og udskiftning, +2',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 68,
      status: JobStatus.offer,
    ),
    JobMatch(
      title: 'Tagarbejde',
      skills: 'Gulvreparation og udskiftning',
      city: 'Copenhagen',
      salary: 'DKK 290',
      matchPercent: 60,
      status: JobStatus.rejected,
      rejectReason: 'In placerat quam laoreet adipiscing. Facilisi quam siteasea nullam tincidunt. Fringilla tellus ornare est at neque. ',
    ),
  ];
}
