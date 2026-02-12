import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class NuanceSlider extends StatelessWidget {
  final int intensityScore; // 1-10
  final String label;

  const NuanceSlider({
    super.key,
    required this.intensityScore,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final normalizedValue = intensityScore / 10.0;

    // Color gradient from green (mild) to purple (moderate) to red (strong)
    Color getColorForValue(double value) {
      if (value <= 0.3) {
        return AppColors.neonMint;
      } else if (value <= 0.6) {
        return AppColors.electricPurple;
      } else {
        return const Color(0xFFFF6B6B);
      }
    }

    final activeColor = getColorForValue(normalizedValue);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Intensity',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.white70,
                  ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: activeColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: activeColor,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Scale labels
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Mild', style: _labelStyle(context, normalizedValue <= 0.3)),
            Text('Moderate',
                style: _labelStyle(
                    context, normalizedValue > 0.3 && normalizedValue <= 0.6)),
            Text('Strong',
                style: _labelStyle(context, normalizedValue > 0.6)),
          ],
        ),
        const SizedBox(height: 8),

        // The slider track
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final position = normalizedValue * width;

            return Stack(
              clipBehavior: Clip.none,
              children: [
                // Background track
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    gradient: const LinearGradient(
                      colors: [
                        AppColors.neonMint,
                        AppColors.electricPurple,
                        Color(0xFFFF6B6B),
                      ],
                    ),
                  ),
                ),
                // Indicator dot
                Positioned(
                  left: position.clamp(8, width - 8) - 8,
                  top: -5,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: activeColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: activeColor.withValues(alpha: 0.5),
                          blurRadius: 8,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 8),

        // Score
        Center(
          child: Text(
            '$intensityScore / 10',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.white30,
                ),
          ),
        ),
      ],
    );
  }

  TextStyle _labelStyle(BuildContext context, bool isActive) {
    return TextStyle(
      fontSize: 11,
      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
      color: isActive ? AppColors.white : AppColors.white30,
    );
  }
}
