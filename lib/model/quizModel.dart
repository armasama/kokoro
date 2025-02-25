// Modèle enrichi de QuestionQuiz
class QuestionQuiz {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final String difficulty; // Niveau de difficulté
  final String category; // Catégorie de la question
  final int points; // Points pour la question

  QuestionQuiz({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    required this.difficulty,
    required this.category,
    required this.points,
  });
}
