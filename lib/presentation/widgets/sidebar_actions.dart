import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class SidebarActions extends StatelessWidget {
  final bool isSaved;
  final VoidCallback onSave;
  final VoidCallback onSpeak;
  final VoidCallback onTranslate;
  final VoidCallback onShare;

  const SidebarActions({
    super.key,
    required this.isSaved,
    required this.onSave,
    required this.onSpeak,
    required this.onTranslate,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _SidebarButton(
          icon: isSaved
              ? Icons.favorite_rounded
              : Icons.favorite_border_rounded,
          label: 'Save',
          color: isSaved ? AppColors.neonMint : AppColors.white,
          onTap: onSave,
        ),
        const SizedBox(height: 20),
        _SidebarButton(
          icon: Icons.mic_rounded,
          label: 'Speak',
          color: AppColors.white,
          onTap: onSpeak,
        ),
        const SizedBox(height: 20),
        _SidebarButton(
          icon: Icons.translate_rounded,
          label: 'A/文',
          color: AppColors.white,
          onTap: onTranslate,
        ),
        const SizedBox(height: 20),
        _SidebarButton(
          icon: Icons.share_rounded,
          label: 'Share',
          color: AppColors.white,
          onTap: onShare,
        ),
      ],
    );
  }
}

class _SidebarButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _SidebarButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  State<_SidebarButton> createState() => _SidebarButtonState();
}

class _SidebarButtonState extends State<_SidebarButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
      lowerBound: 0.8,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.reverse(),
      onTapUp: (_) {
        _controller.forward();
        widget.onTap();
      },
      onTapCancel: () => _controller.forward(),
      child: ScaleTransition(
        scale: _controller,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primaryBlack.withValues(alpha: 0.4),
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.white.withValues(alpha: 0.15),
                ),
              ),
              child: Icon(widget.icon, color: widget.color, size: 24),
            ),
            const SizedBox(height: 4),
            Text(
              widget.label,
              style: TextStyle(
                color: widget.color,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
