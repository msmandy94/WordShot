import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/mock/mock_words.dart';

class QuizOverlay extends StatefulWidget {
  final VoidCallback onDismiss;

  const QuizOverlay({super.key, required this.onDismiss});

  @override
  State<QuizOverlay> createState() => _QuizOverlayState();
}

class _QuizOverlayState extends State<QuizOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;
  int? _selectedIndex;
  bool _answered = false;
  late int _correctIndex;
  late String _targetWord;
  late String _definition;
  late List<String> _options;

  @override
  void initState() {
    super.initState();

    _animController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutBack),
    );
    _animController.forward();

    // Generate a random quiz question from mock words
    final words = List.of(mockWords)..shuffle();
    final target = words.first;
    _targetWord = target.wordString;
    _definition = target.definition;

    final otherWords = words.skip(1).take(3).map((w) => w.wordString).toList();
    _options = [_targetWord, ...otherWords]..shuffle();
    _correctIndex = _options.indexOf(_targetWord);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _onSelectAnswer(int index) {
    if (_answered) return;
    setState(() {
      _selectedIndex = index;
      _answered = true;
    });
    HapticFeedback.mediumImpact();

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) widget.onDismiss();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _answered ? widget.onDismiss : null,
      child: Container(
        color: AppColors.primaryBlack.withValues(alpha: 0.4),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Center(
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.secondaryDark,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.white10),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.electricPurple.withValues(alpha: 0.2),
                      blurRadius: 40,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.electricPurple.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.bolt_rounded,
                              color: AppColors.electricPurple, size: 18),
                          const SizedBox(width: 4),
                          Text(
                            'Snap Quiz',
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(
                                  color: AppColors.electricPurple,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Question
                    Text(
                      'Which word means:',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '"$_definition"',
                      textAlign: TextAlign.center,
                      style:
                          Theme.of(context).textTheme.headlineMedium?.copyWith(
                                fontStyle: FontStyle.italic,
                              ),
                    ),
                    const SizedBox(height: 28),

                    // Options
                    ...List.generate(
                      _options.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _QuizOptionButton(
                          text: _options[index],
                          isSelected: _selectedIndex == index,
                          isCorrect: index == _correctIndex,
                          showResult: _answered,
                          onTap: () => _onSelectAnswer(index),
                        ),
                      ),
                    ),

                    // Result message
                    if (_answered) ...[
                      const SizedBox(height: 8),
                      AnimatedOpacity(
                        opacity: _answered ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 300),
                        child: Text(
                          _selectedIndex == _correctIndex
                              ? 'Correct! Keep scrolling!'
                              : 'Not quite. The answer is "$_targetWord".',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _selectedIndex == _correctIndex
                                ? AppColors.neonMint
                                : AppColors.error,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuizOptionButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool showResult;
  final VoidCallback onTap;

  const _QuizOptionButton({
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    required this.showResult,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor = AppColors.cardDark;
    Color borderColor = AppColors.white10;
    Color textColor = AppColors.white;

    if (showResult) {
      if (isCorrect) {
        bgColor = AppColors.neonMint.withValues(alpha: 0.15);
        borderColor = AppColors.neonMint;
        textColor = AppColors.neonMint;
      } else if (isSelected && !isCorrect) {
        bgColor = AppColors.error.withValues(alpha: 0.15);
        borderColor = AppColors.error;
        textColor = AppColors.error;
      }
    } else if (isSelected) {
      bgColor = AppColors.electricPurple.withValues(alpha: 0.15);
      borderColor = AppColors.electricPurple;
    }

    return GestureDetector(
      onTap: showResult ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            if (showResult && isCorrect)
              const Icon(Icons.check_circle_rounded,
                  color: AppColors.neonMint, size: 20),
            if (showResult && isSelected && !isCorrect)
              const Icon(Icons.cancel_rounded,
                  color: AppColors.error, size: 20),
          ],
        ),
      ),
    );
  }
}
