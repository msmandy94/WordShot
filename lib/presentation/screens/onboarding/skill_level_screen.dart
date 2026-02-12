import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/onboarding_provider.dart';

class SkillLevelScreen extends ConsumerWidget {
  const SkillLevelScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedLevel = ref.watch(selectedSkillLevelProvider);

    final levels = [
      _LevelOption(
        key: 'beginner',
        title: 'Beginner',
        subtitle: 'A1 - A2',
        description: 'I know basic words and simple phrases.',
        icon: Icons.emoji_nature_rounded,
        color: AppColors.neonMint,
      ),
      _LevelOption(
        key: 'intermediate',
        title: 'Intermediate',
        subtitle: 'B1 - B2',
        description: 'I can understand most conversations.',
        icon: Icons.trending_up_rounded,
        color: AppColors.electricPurple,
      ),
      _LevelOption(
        key: 'advanced',
        title: 'Advanced',
        subtitle: 'C1 - C2',
        description: 'I want to learn nuances and slang.',
        icon: Icons.rocket_launch_rounded,
        color: const Color(0xFFFF6B6B),
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.primaryBlack,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              // Back button
              GestureDetector(
                onTap: () => context.go('/onboarding/shows'),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.white10,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.arrow_back_rounded,
                    color: AppColors.white,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.primaryGradient.createShader(bounds),
                child: Text(
                  "What's your\nlevel?",
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium
                      ?.copyWith(color: AppColors.white),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "This helps us pick the right words for you.",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 40),
              // Level cards
              ...levels.map((level) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _LevelCard(
                      level: level,
                      isSelected: selectedLevel == level.key,
                      onTap: () {
                        ref
                            .read(selectedSkillLevelProvider.notifier)
                            .select(level.key);
                      },
                    ),
                  )),
              const Spacer(),
              // Continue button
              AnimatedOpacity(
                opacity: selectedLevel != null ? 1.0 : 0.3,
                duration: const Duration(milliseconds: 300),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: selectedLevel != null
                        ? () => context.go('/onboarding/loading')
                        : null,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Let\'s Go'),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward_rounded, size: 20),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelOption {
  final String key;
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color color;

  _LevelOption({
    required this.key,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class _LevelCard extends StatelessWidget {
  final _LevelOption level;
  final bool isSelected;
  final VoidCallback onTap;

  const _LevelCard({
    required this.level,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected
              ? level.color.withValues(alpha: 0.12)
              : AppColors.cardDark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? level.color.withValues(alpha: 0.6)
                : AppColors.white10,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: level.color.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(level.icon, color: level.color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        level.title,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: level.color.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          level.subtitle,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: level.color,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    level.description,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle_rounded, color: level.color, size: 24),
          ],
        ),
      ),
    );
  }
}
