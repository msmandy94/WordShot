class QuizQuestion {
  final String id;
  final String wordId;
  final String clipId;
  final String question;
  final List<String> options;
  final int correctIndex;

  const QuizQuestion({
    required this.id,
    required this.wordId,
    required this.clipId,
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  String get correctAnswer => options[correctIndex];
}
