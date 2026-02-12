import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../core/theme/app_colors.dart';

class ClipPlayer extends StatefulWidget {
  final String videoUrl;
  final bool isActive;
  final bool isSlowMotion;
  final VoidCallback? onVideoTap;

  const ClipPlayer({
    super.key,
    required this.videoUrl,
    this.isActive = true,
    this.isSlowMotion = false,
    this.onVideoTap,
  });

  @override
  State<ClipPlayer> createState() => _ClipPlayerState();
}

class _ClipPlayerState extends State<ClipPlayer> {
  late VideoPlayerController _controller;
  bool _initialized = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.videoUrl),
    );

    try {
      await _controller.initialize();
      _controller.setLooping(true);
      _controller.setVolume(1.0);

      if (widget.isActive) {
        _controller.play();
      }

      if (mounted) {
        setState(() {
          _initialized = true;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasError = true;
        });
      }
    }
  }

  @override
  void didUpdateWidget(ClipPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isActive != oldWidget.isActive) {
      if (widget.isActive) {
        _controller.play();
      } else {
        _controller.pause();
      }
    }

    if (widget.isSlowMotion != oldWidget.isSlowMotion) {
      _controller.setPlaybackSpeed(widget.isSlowMotion ? 0.5 : 1.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return Container(
        color: AppColors.secondaryDark,
        child: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline_rounded,
                  color: AppColors.white30, size: 48),
              SizedBox(height: 12),
              Text(
                'Failed to load clip',
                style: TextStyle(color: AppColors.white50),
              ),
            ],
          ),
        ),
      );
    }

    if (!_initialized) {
      return Container(
        color: AppColors.primaryBlack,
        child: const Center(
          child: CircularProgressIndicator(
            color: AppColors.electricPurple,
            strokeWidth: 2,
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        if (widget.onVideoTap != null) {
          widget.onVideoTap!();
        } else {
          // Toggle play/pause
          if (_controller.value.isPlaying) {
            _controller.pause();
          } else {
            _controller.play();
          }
        }
      },
      child: Container(
        color: AppColors.primaryBlack,
        child: Center(
          child: AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          ),
        ),
      ),
    );
  }
}
