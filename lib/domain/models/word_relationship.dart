class WordRelationship {
  final String wordAId;
  final String wordBId;
  final double similarityScore; // 0.0 - 1.0

  const WordRelationship({
    required this.wordAId,
    required this.wordBId,
    required this.similarityScore,
  });

  bool get isHighSimilarity => similarityScore >= 0.8;
}
