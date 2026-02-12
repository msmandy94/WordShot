import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/clip.dart';
import '../../domain/models/word.dart';
import '../../domain/models/show.dart';
import 'repository_providers.dart';
import 'onboarding_provider.dart';

// Feed clips
final feedClipsProvider = FutureProvider<List<Clip>>((ref) async {
  final clipRepo = ref.watch(clipRepositoryProvider);
  final selectedShows = ref.watch(selectedShowIdsProvider);
  return clipRepo.getClipsForFeed(
    showIds: selectedShows.isEmpty ? null : selectedShows.toList(),
  );
});

// Current clip index in feed
class CurrentClipIndexNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void set(int index) => state = index;
  void next() => state++;
}

final currentClipIndexProvider =
    NotifierProvider<CurrentClipIndexNotifier, int>(
        CurrentClipIndexNotifier.new);

// Clips viewed count (for quiz trigger)
class ClipsViewedCountNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void increment() => state++;
  void reset() => state = 0;
}

final clipsViewedCountProvider =
    NotifierProvider<ClipsViewedCountNotifier, int>(
        ClipsViewedCountNotifier.new);

// Get word for a clip
final wordForClipProvider =
    FutureProvider.family<Word?, String>((ref, wordId) async {
  final wordRepo = ref.watch(wordRepositoryProvider);
  return wordRepo.getWordById(wordId);
});

// Get show for a clip
final showForClipProvider =
    FutureProvider.family<TvShow?, String>((ref, showId) async {
  final showRepo = ref.watch(showRepositoryProvider);
  return showRepo.getShowById(showId);
});

// Word saved state map
class SavedWordsNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  void toggleSave(String wordId) {
    if (state.contains(wordId)) {
      state = {...state}..remove(wordId);
    } else {
      state = {...state, wordId};
    }
  }

  bool isSaved(String wordId) => state.contains(wordId);
}

final savedWordsSetProvider =
    NotifierProvider<SavedWordsNotifier, Set<String>>(SavedWordsNotifier.new);

// Subtitles visible
class SubtitlesVisibleNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void show() => state = true;
  void hide() => state = false;
  void toggle() => state = !state;
}

final subtitlesVisibleProvider =
    NotifierProvider<SubtitlesVisibleNotifier, bool>(
        SubtitlesVisibleNotifier.new);
