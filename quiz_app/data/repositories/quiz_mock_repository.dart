import 'package:flutter_lesson/quiz_app/models/quiz.dart';

class QuizMockRepository {
  Quiz loadQuiz() {
    final questions = <Question>[
      Question(
        title: "What is 2 + 2?",
        choices: ["1", "2", "3", "4"],
        goodChoice: "4",
      ),
      Question(
        title: "Who is the best teacher?",
        choices: ["Ronan", "Hongly", "Leangsiv"],
        goodChoice: "Ronan",
      ),
      Question(
        title: "How many day of the week?",
        choices: ["1", "2", "3", "7"],
        goodChoice: "7",
      ),
    ];
    return Quiz(questions: questions);
  }
}
