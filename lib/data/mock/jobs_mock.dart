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
  });

  final String title;
  final String skills;
  final String city;
  final String salary;
  final int matchPercent;
  final bool isNew;
  final JobStatus status;
  final String? rejectReason;
}

/// Mock values for the Jobs screens (Figma 11278:18289).
class JobsMock {
  static const profileCompletion = 80; // ring asset is drawn at 80%

  static const matches = [
    JobMatch(
      title: 'Spjæld og Service',
      skills: 'Gulvreparation og udskiftning, +2',
      city: 'Copenhagen',
      salary: 'DKK 190-200',
      matchPercent: 89,
      isNew: true,
      status: JobStatus.offer,
    ),
    JobMatch(
      title: 'Tilbygninger',
      skills: 'Beklædning',
      city: 'Copenhagen',
      salary: 'DKK 190-200',
      matchPercent: 80,
      isNew: true,
      status: JobStatus.interview,
    ),
    JobMatch(
      title: 'Renovering',
      skills: 'Beklædning, Gipsarbejde, +1',
      city: 'Copenhagen',
      salary: 'DKK 190-200',
      matchPercent: 72,
      status: JobStatus.interview,
    ),
    JobMatch(
      title: 'Nybyg',
      skills: 'Gulvreparation og udskiftning, +2',
      city: 'Copenhagen',
      salary: 'DKK 190-200',
      matchPercent: 68,
      status: JobStatus.offer,
    ),
    // No offer / interview yet (requested; not in Figma).
    JobMatch(
      title: 'Gipsarbejde',
      skills: 'Beklædning, Gipsarbejde',
      city: 'Copenhagen',
      salary: 'DKK 190-200',
      matchPercent: 65,
    ),
    JobMatch(
      title: 'Tagarbejde',
      skills: 'Gulvreparation og udskiftning',
      city: 'Copenhagen',
      salary: 'DKK 190-200',
      matchPercent: 60,
      status: JobStatus.rejected,
      rejectReason:
          'In placerat quam laoreet adipiscing. Facilisi quam siteasea nullam tincidunt. Fringilla tellus ornare est at neque. ',
    ),
  ];
}
