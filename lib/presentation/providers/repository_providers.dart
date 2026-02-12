import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/show_repository.dart';
import '../../domain/repositories/clip_repository.dart';
import '../../domain/repositories/word_repository.dart';
import '../../domain/repositories/user_progress_repository.dart';
import '../../data/repositories/mock_show_repository.dart';
import '../../data/repositories/mock_clip_repository.dart';
import '../../data/repositories/mock_word_repository.dart';
import '../../data/repositories/mock_user_progress_repository.dart';

final showRepositoryProvider = Provider<ShowRepository>((ref) {
  return MockShowRepository();
});

final clipRepositoryProvider = Provider<ClipRepository>((ref) {
  return MockClipRepository();
});

final wordRepositoryProvider = Provider<WordRepository>((ref) {
  return MockWordRepository();
});

final userProgressRepositoryProvider = Provider<UserProgressRepository>((ref) {
  return MockUserProgressRepository();
});
