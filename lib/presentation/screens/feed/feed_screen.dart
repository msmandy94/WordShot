import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../domain/models/clip.dart';
import '../../providers/feed_provider.dart';
import '../../widgets/clip_player.dart';
import '../../widgets/word_bubble.dart';
import '../../widgets/sidebar_actions.dart';
import '../../widgets/heart_animation.dart';
import '../quiz/quiz_overlay.dart';

class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});

  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> {
  final PageController _pageController = PageController();
  bool _isLongPressing = false;
  bool _showSubtitles = false;
  bool _showQuiz = false;
  bool _showHeartAnimation = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onDoubleTap(String wordId) {
    // Only save (not unsave) on double tap, like Instagram
    final savedWords = ref.read(savedWordsSetProvider);
    if (!savedWords.contains(wordId)) {
      ref.read(savedWordsSetProvider.notifier).toggleSave(wordId);
    }
    setState(() => _showHeartAnimation = true);
    HapticFeedback.lightImpact();
  }

  void _onPageChanged(int index) {
    ref.read(currentClipIndexProvider.notifier).set(index);
    ref.read(clipsViewedCountProvider.notifier).increment();

    final viewedCount = ref.read(clipsViewedCountProvider);
    if (viewedCount > 0 &&
        viewedCount % AppConstants.quizIntervalClips == 0) {
      setState(() => _showQuiz = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final clipsAsync = ref.watch(feedClipsProvider);

    return Stack(
      children: [
        clipsAsync.when(
          data: (clips) {
            if (clips.isEmpty) {
              return const Center(
                child: Text(
                  'No clips available.\nTry selecting more shows!',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.white50),
                ),
              );
            }

            return PageView.builder(
              controller: _pageController,
              scrollDirection: Axis.vertical,
              itemCount: clips.length,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, index) {
                final clip = clips[index];
                final currentIndex = ref.watch(currentClipIndexProvider);
                final isActive = index == currentIndex;

                return _ClipPage(
                  clip: clip,
                  isActive: isActive,
                  isSlowMotion: _isLongPressing,
                  showSubtitles: _showSubtitles,
                  onDoubleTap: () => _onDoubleTap(clip.targetWordId),
                  onLongPressStart: () {
                    setState(() {
                      _isLongPressing = true;
                      _showSubtitles = true;
                    });
                    HapticFeedback.mediumImpact();
                  },
                  onLongPressEnd: () {
                    setState(() {
                      _isLongPressing = false;
                      _showSubtitles = false;
                    });
                  },
                );
              },
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(
              color: AppColors.electricPurple,
            ),
          ),
          error: (e, _) => Center(
            child: Text('Error: $e',
                style: const TextStyle(color: AppColors.white50)),
          ),
        ),

        // Heart animation (double-tap)
        if (_showHeartAnimation)
          Center(
            child: HeartAnimation(
              onComplete: () {
                if (mounted) {
                  setState(() => _showHeartAnimation = false);
                }
              },
            ),
          ),

        // Quiz overlay
        if (_showQuiz)
          QuizOverlay(
            onDismiss: () => setState(() => _showQuiz = false),
          ),
      ],
    );
  }
}

class _ClipPage extends ConsumerWidget {
  final Clip clip;
  final bool isActive;
  final bool isSlowMotion;
  final bool showSubtitles;
  final VoidCallback onDoubleTap;
  final VoidCallback onLongPressStart;
  final VoidCallback onLongPressEnd;

  const _ClipPage({
    required this.clip,
    required this.isActive,
    required this.isSlowMotion,
    required this.showSubtitles,
    required this.onDoubleTap,
    required this.onLongPressStart,
    required this.onLongPressEnd,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wordAsync = ref.watch(wordForClipProvider(clip.targetWordId));
    final showAsync = ref.watch(showForClipProvider(clip.showId));
    final savedWords = ref.watch(savedWordsSetProvider);
    final isSaved = savedWords.contains(clip.targetWordId);

    return GestureDetector(
      onDoubleTap: onDoubleTap,
      onLongPressStart: (_) => onLongPressStart(),
      onLongPressEnd: (_) => onLongPressEnd(),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Video player
          ClipPlayer(
            videoUrl: clip.videoUrl,
            isActive: isActive,
            isSlowMotion: isSlowMotion,
          ),

          // Dark gradient overlay at bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 300,
            child: Container(
              decoration: const BoxDecoration(
                gradient: AppColors.darkOverlay,
              ),
            ),
          ),

          // Bottom info section
          Positioned(
            bottom: 80,
            left: 16,
            right: 80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Show info
                showAsync.when(
                  data: (show) => show != null
                      ? Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                show.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: AppColors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              clip.episodeLabel,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.white50),
                            ),
                          ],
                        )
                      : const SizedBox.shrink(),
                  loading: () => const SizedBox.shrink(),
                  error: (_, _) => const SizedBox.shrink(),
                ),
                const SizedBox(height: 8),

                // Character name
                Text(
                  clip.characterName,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 12),

                // Word bubble
                wordAsync.when(
                  data: (word) => word != null
                      ? WordBubble(
                          word: word,
                          showDefinition: true,
                          onTap: () {
                            context.push('/word-hub/${word.id}');
                          },
                        )
                      : const SizedBox.shrink(),
                  loading: () => const SizedBox.shrink(),
                  error: (_, _) => const SizedBox.shrink(),
                ),

                // Subtitles (hold to reveal)
                if (showSubtitles) ...[
                  const SizedBox(height: 12),
                  AnimatedOpacity(
                    opacity: showSubtitles ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 200),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlack.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        clip.subtitleText,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.white,
                              height: 1.4,
                            ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Sidebar actions
          Positioned(
            right: 12,
            bottom: 120,
            child: SidebarActions(
              isSaved: isSaved,
              onSave: () {
                ref
                    .read(savedWordsSetProvider.notifier)
                    .toggleSave(clip.targetWordId);
                HapticFeedback.lightImpact();
              },
              onSpeak: () {
                // TODO: Implement pronunciation
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Pronunciation coming soon!'),
                    duration: Duration(seconds: 1),
                    backgroundColor: AppColors.cardDark,
                  ),
                );
              },
              onTranslate: () {
                // TODO: Implement translation
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Translation coming soon!'),
                    duration: Duration(seconds: 1),
                    backgroundColor: AppColors.cardDark,
                  ),
                );
              },
              onShare: () {
                // TODO: Implement sharing
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Sharing coming soon!'),
                    duration: Duration(seconds: 1),
                    backgroundColor: AppColors.cardDark,
                  ),
                );
              },
            ),
          ),

          // Slow motion indicator
          if (isSlowMotion)
            Positioned(
              top: MediaQuery.of(context).padding.top + 16,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlack.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.slow_motion_video_rounded,
                          color: AppColors.neonMint, size: 18),
                      SizedBox(width: 6),
                      Text(
                        '0.5x',
                        style: TextStyle(
                          color: AppColors.neonMint,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // Double-tap save animation would go here
        ],
      ),
    );
  }
}
