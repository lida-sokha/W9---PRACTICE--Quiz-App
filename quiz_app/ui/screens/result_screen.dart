import 'package:flutter/material.dart';
import 'package:flutter_lesson/quiz_app/models/quiz.dart';
import 'package:flutter_lesson/quiz_app/ui/screens/welcome_screen.dart';

class ResultScreen extends StatelessWidget {
  final Quiz quiz;

  const ResultScreen({super.key, required this.quiz});
  void restartQuiz(context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => WelcomeScreen()));
  }

  TextStyle _getChoiceTextStyle({
    required String choice,
    required String goodChoice,
    required String userAnswer,
  }) {
    const baseStyle = TextStyle(fontSize: 14);

    if (choice == goodChoice) {
      return baseStyle.copyWith(
        color: Colors.lightGreenAccent,
        fontWeight: FontWeight.bold,
      );
    } else if (choice == userAnswer && choice != goodChoice) {
      return baseStyle.copyWith(
        color: Colors.redAccent,
        fontWeight: FontWeight.bold,
      );
    }
    return baseStyle;
  }

  IconData? _getChoiceIcon({
    required String choice,
    required String goodChoice,
  }) {
    if (choice == goodChoice) {
      return Icons.check;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final score = quiz.answers
        .where((a) => a.answerChoice == a.question.goodChoice)
        .length;

    return Scaffold(
      backgroundColor: Colors.blue,
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: Text(
              "You answered $score out of ${quiz.questions.length}!",
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 30),

          ...quiz.answers.asMap().entries.map((entry) {
            final index = entry.key;
            final a = entry.value;
            final isCorrect = a.answerChoice == a.question.goodChoice;

            return Padding(
              padding: const EdgeInsets.only(bottom: 30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 12,
                        backgroundColor: isCorrect ? Colors.green : Colors.red,
                        child: Text(
                          '${index + 1}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          a.question.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  ...a.question.choices.map((choice) {
                    final style = _getChoiceTextStyle(
                      choice: choice,
                      goodChoice: a.question.goodChoice,
                      userAnswer: a.answerChoice,
                    );
                    final icon = _getChoiceIcon(
                      choice: choice,
                      goodChoice: a.question.goodChoice,
                    );

                    return Padding(
                      padding: const EdgeInsets.only(left: 30.0, top: 5),
                      child: Row(
                        children: [
                          if (icon != null)
                            Icon(icon, color: style.color, size: 20)
                          else
                            const SizedBox(width: 20),

                          const SizedBox(width: 5),

                          Text(choice, style: style),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            );
          }),

          const SizedBox(height: 30),
          Center(
            child: ElevatedButton(
              onPressed: () {
                restartQuiz(context);
              },
              style: ElevatedButton.styleFrom(
                elevation: 10,

                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                'Restart Quiz',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
