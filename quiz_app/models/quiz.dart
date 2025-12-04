class Quiz {
  final List<Question> questions;
  final List<Answer> answers = [];
  Quiz({required this.questions});

  int getScore() {
    int score = 0;
    for (var answer in answers) {
      if (answer.isCorrect()) {
        score++;
      }
    }
    return score;
  }
}

class Question {
  final String title;
  final List<String> choices;
  final String goodChoice;

  Question({
    required this.title,
    required this.choices,
    required this.goodChoice,
  });
}

class Answer {
  final Question question;
  final String answerChoice;

  Answer({required this.question, required this.answerChoice});
  bool isCorrect() {
    return answerChoice == question.goodChoice;
  }
}
