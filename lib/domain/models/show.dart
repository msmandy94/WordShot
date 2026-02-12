class TvShow {
  final String id;
  final String title;
  final String posterUrl;
  final String genre;
  final String description;
  final int yearStart;
  final int? yearEnd;

  const TvShow({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.genre,
    this.description = '',
    required this.yearStart,
    this.yearEnd,
  });

  String get yearRange =>
      yearEnd != null ? '$yearStart-$yearEnd' : '$yearStart-';
}
