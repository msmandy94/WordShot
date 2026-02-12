class AppConstants {
  AppConstants._();

  static const String appName = 'WordShot';

  // Onboarding
  static const int minShowSelections = 3;
  static const int maxShowSelections = 5;

  // Feed
  static const int quizIntervalClips = 7;
  static const double slowMotionSpeed = 0.5;
  static const Duration clipDuration = Duration(seconds: 15);

  // Quiz
  static const int quizOptionsCount = 4;

  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);
  static const Duration longAnimation = Duration(milliseconds: 800);

  // CEFR Levels
  static const List<String> cefrLevels = [
    'A1',
    'A2',
    'B1',
    'B2',
    'C1',
    'C2',
  ];

  // Skill level display names
  static const Map<String, String> skillLevels = {
    'beginner': 'Beginner (A1-A2)',
    'intermediate': 'Intermediate (B1-B2)',
    'advanced': 'Advanced (C1-C2)',
  };
}
