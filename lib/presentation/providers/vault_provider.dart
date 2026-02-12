import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/word.dart';
import 'repository_providers.dart';
import 'feed_provider.dart';

// Saved words with their details
final savedWordsDetailProvider = FutureProvider<List<Word>>((ref) async {
  final wordRepo = ref.watch(wordRepositoryProvider);
  final savedIds = ref.watch(savedWordsSetProvider);
  final words = <Word>[];
  for (final id in savedIds) {
    final word = await wordRepo.getWordById(id);
    if (word != null) words.add(word);
  }
  return words;
});

// Mastery percentages by show
final masteryByShowProvider = FutureProvider<Map<String, double>>((ref) async {
  final progressRepo = ref.watch(userProgressRepositoryProvider);
  return progressRepo.getMasteryByShow();
});
