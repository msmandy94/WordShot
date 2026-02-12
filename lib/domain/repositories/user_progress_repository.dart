import '../models/user_progress.dart';

abstract class UserProgressRepository {
  Future<UserProgress?> getProgress(String wordId);
  Future<List<UserProgress>> getSavedWords();
  Future<void> saveWord(String wordId);
  Future<void> unsaveWord(String wordId);
  Future<void> updateMastery(String wordId, MasteryLevel level);
  Future<void> recordQuizAttempt(String wordId, bool correct);
  Future<Map<String, double>> getMasteryByShow();
}
