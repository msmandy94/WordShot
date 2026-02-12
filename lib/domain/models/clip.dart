class Clip {
  final String id;
  final String videoUrl;
  final String showId;
  final String targetWordId;
  final Duration timestampStart;
  final Duration timestampEnd;
  final String subtitleText;
  final String? thumbnailUrl;
  final String characterName;
  final int seasonNumber;
  final int episodeNumber;

  const Clip({
    required this.id,
    required this.videoUrl,
    required this.showId,
    required this.targetWordId,
    required this.timestampStart,
    required this.timestampEnd,
    required this.subtitleText,
    this.thumbnailUrl,
    required this.characterName,
    required this.seasonNumber,
    required this.episodeNumber,
  });

  Duration get duration => timestampEnd - timestampStart;

  String get episodeLabel => 'S${seasonNumber.toString().padLeft(2, '0')}E${episodeNumber.toString().padLeft(2, '0')}';
}
