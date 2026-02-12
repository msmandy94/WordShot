import 'package:flutter/material.dart' hide Clip;
import 'package:flutter/material.dart' as material show Clip;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/models/clip.dart';
import '../../../domain/models/word.dart';
import '../../../domain/models/word_relationship.dart';
import '../../providers/repository_providers.dart';
import '../../providers/feed_provider.dart';
import '../../widgets/nuance_slider.dart';

// Providers specific to word hub
final wordHubWordProvider =
    FutureProvider.family<Word?, String>((ref, wordId) async {
  final repo = ref.watch(wordRepositoryProvider);
  return repo.getWordById(wordId);
});

final wordHubClipsProvider =
    FutureProvider.family<List<Clip>, String>((ref, wordId) async {
  final repo = ref.watch(clipRepositoryProvider);
  return repo.getClipsByWord(wordId);
});

final wordHubRelatedProvider =
    FutureProvider.family<List<Word>, String>((ref, wordId) async {
  final repo = ref.watch(wordRepositoryProvider);
  return repo.getRelatedWords(wordId);
});

final wordHubRelationshipsProvider =
    FutureProvider.family<List<WordRelationship>, String>((ref, wordId) async {
  final repo = ref.watch(wordRepositoryProvider);
  return repo.getWordRelationships(wordId);
});

class WordHubScreen extends ConsumerWidget {
  final String wordId;

  const WordHubScreen({super.key, required this.wordId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wordAsync = ref.watch(wordHubWordProvider(wordId));
    final clipsAsync = ref.watch(wordHubClipsProvider(wordId));
    final relatedAsync = ref.watch(wordHubRelatedProvider(wordId));
    final savedWords = ref.watch(savedWordsSetProvider);
    final isSaved = savedWords.contains(wordId);

    return Scaffold(
      backgroundColor: AppColors.primaryBlack,
      body: wordAsync.when(
        data: (word) {
          if (word == null) {
            return const Center(
              child: Text('Word not found',
                  style: TextStyle(color: AppColors.white50)),
            );
          }
          return CustomScrollView(
            slivers: [
              // Custom app bar
              SliverAppBar(
                backgroundColor: AppColors.secondaryDark,
                pinned: true,
                expandedHeight: 200,
                leading: IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                actions: [
                  IconButton(
                    icon: Icon(
                      isSaved
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isSaved ? AppColors.neonMint : AppColors.white,
                    ),
                    onPressed: () {
                      ref
                          .read(savedWordsSetProvider.notifier)
                          .toggleSave(wordId);
                    },
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.electricPurple.withValues(alpha: 0.3),
                          AppColors.secondaryDark,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: MediaQuery.of(context).padding.top + 56,
                        left: 24,
                        right: 24,
                        bottom: 16,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Word with pronunciation
                          Text(
                            word.wordString,
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge
                                ?.copyWith(
                                  color: AppColors.white,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                word.pronunciation,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: AppColors.electricPurple,
                                      fontStyle: FontStyle.italic,
                                    ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppColors.white10,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  word.partOfSpeech,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: AppColors.white50,
                                      ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color:
                                      AppColors.neonMint.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  word.cefrLevel,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: AppColors.neonMint,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Definition
                      Text(
                        'Definition',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.cardDark,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              word.definition,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(height: 1.5),
                            ),
                            if (word.exampleSentence != null) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.white.withValues(alpha: 0.05),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border(
                                    left: BorderSide(
                                      color: AppColors.electricPurple,
                                      width: 3,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  '"${word.exampleSentence!}"',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontStyle: FontStyle.italic,
                                        color: AppColors.white70,
                                      ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Nuance Slider
                      NuanceSlider(
                        intensityScore: word.intensityScore,
                        label: word.intensityLabel,
                      ),
                      const SizedBox(height: 28),

                      // Clips using this word (Instagram music style)
                      Row(
                        children: [
                          const Icon(Icons.play_circle_outline_rounded,
                              color: AppColors.electricPurple, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Scenes with "${word.wordString}"',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      clipsAsync.when(
                        data: (clips) => clips.isEmpty
                            ? _emptyState('No clips found')
                            : _ClipsGrid(clips: clips),
                        loading: () => const SizedBox(
                          height: 120,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: AppColors.electricPurple,
                              strokeWidth: 2,
                            ),
                          ),
                        ),
                        error: (_, _) => _emptyState('Error loading clips'),
                      ),
                      const SizedBox(height: 28),

                      // Related / Similar Words
                      Row(
                        children: [
                          const Icon(Icons.hub_outlined,
                              color: AppColors.neonMint, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Related Words',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      relatedAsync.when(
                        data: (words) => words.isEmpty
                            ? _emptyState('No related words')
                            : _RelatedWordsList(
                                words: words, currentWordId: wordId),
                        loading: () => const SizedBox(
                          height: 80,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: AppColors.neonMint,
                              strokeWidth: 2,
                            ),
                          ),
                        ),
                        error: (_, _) =>
                            _emptyState('Error loading related words'),
                      ),

                      const SizedBox(height: 60),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.electricPurple),
        ),
        error: (e, _) => Center(
          child: Text('Error: $e',
              style: const TextStyle(color: AppColors.white50)),
        ),
      ),
    );
  }

  Widget _emptyState(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(color: AppColors.white30),
      ),
    );
  }
}

class _ClipsGrid extends StatelessWidget {
  final List<Clip> clips;

  const _ClipsGrid({required this.clips});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: clips.length,
        itemBuilder: (context, index) {
          final clip = clips[index];
          return Container(
            width: 130,
            margin: EdgeInsets.only(right: index < clips.length - 1 ? 12 : 0),
            decoration: BoxDecoration(
              color: AppColors.cardDark,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.white10),
            ),
            clipBehavior: material.Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Thumbnail placeholder
                Container(
                  color: AppColors.secondaryDark,
                  child: const Center(
                    child: Icon(Icons.play_circle_filled_rounded,
                        color: AppColors.white30, size: 36),
                  ),
                ),
                // Overlay info
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.transparent, Color(0xDD000000)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          clip.characterName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          clip.episodeLabel,
                          style: const TextStyle(
                            color: AppColors.white50,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _RelatedWordsList extends ConsumerWidget {
  final List<Word> words;
  final String currentWordId;

  const _RelatedWordsList({
    required this.words,
    required this.currentWordId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final relationshipsAsync =
        ref.watch(wordHubRelationshipsProvider(currentWordId));

    return Column(
      children: words.map((word) {
        final similarity = relationshipsAsync.when(
          data: (rels) {
            final rel = rels.where((r) =>
                (r.wordAId == word.id && r.wordBId == currentWordId) ||
                (r.wordBId == word.id && r.wordAId == currentWordId));
            return rel.isNotEmpty ? rel.first.similarityScore : null;
          },
          loading: () => null,
          error: (_, _) => null,
        );

        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.cardDark,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.white10),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          word.wordString,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        if (similarity != null) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: similarity >= 0.8
                                  ? AppColors.neonMint.withValues(alpha: 0.2)
                                  : AppColors.white10,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${(similarity * 100).toInt()}% similar',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: similarity >= 0.8
                                    ? AppColors.neonMint
                                    : AppColors.white50,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      word.definition,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios_rounded,
                    size: 16, color: AppColors.white30),
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => WordHubScreen(wordId: word.id),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
