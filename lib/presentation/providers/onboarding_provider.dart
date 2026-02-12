import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/show.dart';
import 'repository_providers.dart';

// Selected shows during onboarding
class SelectedShowIdsNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => {};

  void toggle(String showId) {
    if (state.contains(showId)) {
      state = {...state}..remove(showId);
    } else {
      state = {...state, showId};
    }
  }

  void clear() => state = {};
}

final selectedShowIdsProvider =
    NotifierProvider<SelectedShowIdsNotifier, Set<String>>(
        SelectedShowIdsNotifier.new);

// Selected skill level
class SelectedSkillLevelNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String level) => state = level;
}

final selectedSkillLevelProvider =
    NotifierProvider<SelectedSkillLevelNotifier, String?>(
        SelectedSkillLevelNotifier.new);

// All available shows
final allShowsProvider = FutureProvider<List<TvShow>>((ref) async {
  final repo = ref.watch(showRepositoryProvider);
  return repo.getAllShows();
});

// Whether onboarding is complete
class OnboardingCompleteNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void complete() => state = true;
}

final onboardingCompleteProvider =
    NotifierProvider<OnboardingCompleteNotifier, bool>(
        OnboardingCompleteNotifier.new);
