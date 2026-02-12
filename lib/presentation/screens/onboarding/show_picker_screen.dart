import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../providers/onboarding_provider.dart';
import '../../widgets/show_poster_card.dart';

class ShowPickerScreen extends ConsumerWidget {
  const ShowPickerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allShows = ref.watch(allShowsProvider);
    final selectedIds = ref.watch(selectedShowIdsProvider);
    final selectionCount = selectedIds.length;

    return Scaffold(
      backgroundColor: AppColors.primaryBlack,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) =>
                        AppColors.primaryGradient.createShader(bounds),
                    child: Text(
                      'Pick Your Shows',
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium
                          ?.copyWith(color: AppColors.white),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Choose ${AppConstants.minShowSelections}+ shows you've watched.\nWe'll teach you words from scenes you know.",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  // Selection counter
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: selectionCount >= AppConstants.minShowSelections
                          ? AppColors.neonMint.withValues(alpha: 0.15)
                          : AppColors.white10,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selectionCount >= AppConstants.minShowSelections
                            ? AppColors.neonMint.withValues(alpha: 0.5)
                            : AppColors.white10,
                      ),
                    ),
                    child: Text(
                      '$selectionCount selected',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color:
                                selectionCount >= AppConstants.minShowSelections
                                    ? AppColors.neonMint
                                    : AppColors.white50,
                          ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Show grid
            Expanded(
              child: allShows.when(
                data: (shows) => GridView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: shows.length,
                  itemBuilder: (context, index) {
                    final show = shows[index];
                    final isSelected = selectedIds.contains(show.id);
                    return ShowPosterCard(
                      show: show,
                      isSelected: isSelected,
                      onTap: () {
                        ref
                            .read(selectedShowIdsProvider.notifier)
                            .toggle(show.id);
                      },
                    );
                  },
                ),
                loading: () => const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.electricPurple,
                  ),
                ),
                error: (e, _) => Center(
                  child: Text('Error loading shows: $e'),
                ),
              ),
            ),
          ],
        ),
      ),
      // Continue button
      floatingActionButton: AnimatedOpacity(
        opacity: selectionCount >= AppConstants.minShowSelections ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 300),
        child: AnimatedSlide(
          offset: selectionCount >= AppConstants.minShowSelections
              ? Offset.zero
              : const Offset(0, 2),
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: FloatingActionButton.extended(
                onPressed: selectionCount >= AppConstants.minShowSelections
                    ? () => context.go('/onboarding/level')
                    : null,
                backgroundColor: AppColors.electricPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Continue',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_rounded,
                        color: AppColors.white),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
