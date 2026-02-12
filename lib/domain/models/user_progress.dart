enum MasteryLevel {
  newWord,
  learning,
  familiar,
  mastered,
}

class UserProgress {
  final String wordId;
  final bool isSaved;
  final MasteryLevel masteryLevel;
  final DateTime? lastReviewedAt;
  final int correctAnswers;
  final int totalAttempts;

  const UserProgress({
    required this.wordId,
    this.isSaved = false,
    this.masteryLevel = MasteryLevel.newWord,
    this.lastReviewedAt,
    this.correctAnswers = 0,
    this.totalAttempts = 0,
  });

  double get accuracy =>
      totalAttempts > 0 ? correctAnswers / totalAttempts : 0.0;

  UserProgress copyWith({
    bool? isSaved,
    MasteryLevel? masteryLevel,
    DateTime? lastReviewedAt,
    int? correctAnswers,
    int? totalAttempts,
  }) {
    return UserProgress(
      wordId: wordId,
      isSaved: isSaved ?? this.isSaved,
      masteryLevel: masteryLevel ?? this.masteryLevel,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      totalAttempts: totalAttempts ?? this.totalAttempts,
    );
  }
}
