import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/models/word.dart';
import '../../providers/feed_provider.dart';
import '../../providers/vault_provider.dart';
import '../../providers/onboarding_provider.dart';

class VaultScreen extends ConsumerWidget {
  const VaultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final savedWordsAsync = ref.watch(savedWordsDetailProvider);
    final savedIds = ref.watch(savedWordsSetProvider);

    return Scaffold(
      backgroundColor: AppColors.primaryBlack,
      body: CustomScrollView(
        slivers: [
          // App bar
          SliverAppBar(
            backgroundColor: AppColors.primaryBlack,
            pinned: true,
            expandedHeight: 160,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 16,
                  left: 24,
                  right: 24,
                  bottom: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ShaderMask(
                      shaderCallback: (bounds) =>
                          AppColors.primaryGradient.createShader(bounds),
                      child: Text(
                        'My Vault',
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium
                            ?.copyWith(color: AppColors.white),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${savedIds.length} words saved',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.white50,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Stats section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: _StatsCards(savedCount: savedIds.length),
            ),
          ),

          // Show mastery section
          SliverToBoxAdapter(
            child: _ShowMasterySection(),
          ),

          // Saved words header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
              child: Row(
                children: [
                  const Icon(Icons.bookmark_rounded,
                      color: AppColors.electricPurple, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Saved Words',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
          ),

          // Saved words list
          if (savedIds.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _EmptyVaultState(),
              ),
            )
          else
            savedWordsAsync.when(
              data: (words) => SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final word = words[index];
                    return _SavedWordCard(
                      word: word,
                      onTap: () => context.push('/word-hub/${word.id}'),
                      onRemove: () {
                        ref
                            .read(savedWordsSetProvider.notifier)
                            .toggleSave(word.id);
                      },
                    );
                  },
                  childCount: words.length,
                ),
              ),
              loading: () => const SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(
                      color: AppColors.electricPurple,
                    ),
                  ),
                ),
              ),
              error: (_, _) => const SliverToBoxAdapter(
                child: Center(
                  child: Text('Error loading words',
                      style: TextStyle(color: AppColors.white50)),
                ),
              ),
            ),

          // Bottom padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
    );
  }
}

class _StatsCards extends StatelessWidget {
  final int savedCount;

  const _StatsCards({required this.savedCount});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.favorite_rounded,
            iconColor: AppColors.neonMint,
            label: 'Saved',
            value: '$savedCount',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.school_rounded,
            iconColor: AppColors.electricPurple,
            label: 'Mastered',
            value: '0',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.local_fire_department_rounded,
            iconColor: const Color(0xFFFF6B6B),
            label: 'Streak',
            value: '1',
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.white10),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.white50,
                ),
          ),
        ],
      ),
    );
  }
}

class _ShowMasterySection extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedShows = ref.watch(selectedShowIdsProvider);
    final allShowsAsync = ref.watch(allShowsProvider);

    return allShowsAsync.when(
      data: (shows) {
        final selectedShowList =
            shows.where((s) => selectedShows.contains(s.id)).toList();
        if (selectedShowList.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
              child: Row(
                children: [
                  const Icon(Icons.donut_large_rounded,
                      color: AppColors.neonMint, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Show Mastery',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: selectedShowList.length,
                itemBuilder: (context, index) {
                  final show = selectedShowList[index];
                  return _ShowMasteryCard(
                    title: show.title,
                    percentage: 0.0, // Starting from 0 for MVP
                    color: index % 2 == 0
                        ? AppColors.electricPurple
                        : AppColors.neonMint,
                  );
                },
              ),
            ),
          ],
        );
      },
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
    );
  }
}

class _ShowMasteryCard extends StatelessWidget {
  final String title;
  final double percentage;
  final Color color;

  const _ShowMasteryCard({
    required this.title,
    required this.percentage,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.white10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Progress ring
          SizedBox(
            width: 48,
            height: 48,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: percentage,
                  strokeWidth: 4,
                  backgroundColor: AppColors.white10,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                ),
                Center(
                  child: Text(
                    '${(percentage * 100).toInt()}%',
                    style: TextStyle(
                      color: color,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.white70,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}

class _SavedWordCard extends StatelessWidget {
  final Word word;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const _SavedWordCard({
    required this.word,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.fromLTRB(24, 0, 24, 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardDark,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.white10),
        ),
        child: Row(
          children: [
            // Intensity dot
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: word.intensityScore <= 3
                    ? AppColors.neonMint
                    : word.intensityScore <= 6
                        ? AppColors.electricPurple
                        : const Color(0xFFFF6B6B),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        word.wordString,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.white10,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          word.cefrLevel,
                          style: const TextStyle(
                            color: AppColors.white50,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    word.definition,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.bookmark_remove_rounded,
                  color: AppColors.white30, size: 20),
              onPressed: onRemove,
            ),
            const Icon(Icons.arrow_forward_ios_rounded,
                color: AppColors.white30, size: 14),
          ],
        ),
      ),
    );
  }
}

class _EmptyVaultState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.white10),
      ),
      child: Column(
        children: [
          Icon(
            Icons.bookmark_add_rounded,
            size: 56,
            color: AppColors.electricPurple.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'No words saved yet',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.white70,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Double-tap or hit the heart icon\non any clip to save words here.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.white30,
                ),
          ),
        ],
      ),
    );
  }
}
