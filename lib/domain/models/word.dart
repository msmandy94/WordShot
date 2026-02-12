class Word {
  final String id;
  final String wordString;
  final String definition;
  final String partOfSpeech;
  final int intensityScore; // 1-10
  final String cefrLevel; // A1, A2, B1, B2, C1, C2
  final String pronunciation;
  final String? exampleSentence;

  const Word({
    required this.id,
    required this.wordString,
    required this.definition,
    required this.partOfSpeech,
    required this.intensityScore,
    required this.cefrLevel,
    required this.pronunciation,
    this.exampleSentence,
  });

  String get intensityLabel {
    if (intensityScore <= 3) return 'Mild';
    if (intensityScore <= 6) return 'Moderate';
    return 'Strong';
  }
}
