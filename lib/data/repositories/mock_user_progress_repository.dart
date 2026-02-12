import '../../domain/models/user_progress.dart';
import '../../domain/repositories/user_progress_repository.dart';
import '../mock/mock_clips.dart';

class MockUserProgressRepository implements UserProgressRepository {
  final Map<String, UserProgress> _progressMap = {};

  @override
  Future<UserProgress?> getProgress(String wordId) async {
    return _progressMap[wordId];
  }

  @override
  Future<List<UserProgress>> getSavedWords() async {
    return _progressMap.values.where((p) => p.isSaved).toList();
  }

  @override
  Future<void> saveWord(String wordId) async {
    final existing = _progressMap[wordId];
    if (existing != null) {
      _progressMap[wordId] = existing.copyWith(isSaved: true);
    } else {
      _progressMap[wordId] = UserProgress(
        wordId: wordId,
        isSaved: true,
      );
    }
  }

  @override
  Future<void> unsaveWord(String wordId) async {
    final existing = _progressMap[wordId];
    if (existing != null) {
      _progressMap[wordId] = existing.copyWith(isSaved: false);
    }
  }

  @override
  Future<void> updateMastery(String wordId, MasteryLevel level) async {
    final existing = _progressMap[wordId];
    if (existing != null) {
      _progressMap[wordId] = existing.copyWith(masteryLevel: level);
    } else {
      _progressMap[wordId] = UserProgress(
        wordId: wordId,
        masteryLevel: level,
      );
    }
  }

  @override
  Future<void> recordQuizAttempt(String wordId, bool correct) async {
    final existing = _progressMap[wordId];
    if (existing != null) {
      _progressMap[wordId] = existing.copyWith(
        correctAnswers: existing.correctAnswers + (correct ? 1 : 0),
        totalAttempts: existing.totalAttempts + 1,
        lastReviewedAt: DateTime.now(),
      );
    } else {
      _progressMap[wordId] = UserProgress(
        wordId: wordId,
        correctAnswers: correct ? 1 : 0,
        totalAttempts: 1,
        lastReviewedAt: DateTime.now(),
      );
    }
  }

  @override
  Future<Map<String, double>> getMasteryByShow() async {
    // Group clips by show and calculate mastery %
    final showWordCounts = <String, int>{};
    final showMasteredCounts = <String, int>{};

    for (final clip in mockClips) {
      showWordCounts[clip.showId] = (showWordCounts[clip.showId] ?? 0) + 1;
      final progress = _progressMap[clip.targetWordId];
      if (progress != null &&
          progress.masteryLevel == MasteryLevel.mastered) {
        showMasteredCounts[clip.showId] =
            (showMasteredCounts[clip.showId] ?? 0) + 1;
      }
    }

    final result = <String, double>{};
    for (final showId in showWordCounts.keys) {
      final total = showWordCounts[showId]!;
      final mastered = showMasteredCounts[showId] ?? 0;
      result[showId] = total > 0 ? mastered / total : 0.0;
    }
    return result;
  }
}
