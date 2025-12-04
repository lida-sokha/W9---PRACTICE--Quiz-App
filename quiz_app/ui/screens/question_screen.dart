import 'package:flutter/material.dart';
import 'package:flutter_lesson/quiz_app/data/repositories/quiz_mock_repository.dart';
import 'package:flutter_lesson/quiz_app/models/quiz.dart';
import 'package:flutter_lesson/quiz_app/ui/screens/result_screen.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  late Quiz quiz;
  int index = 0;
  List<Answer> answers = [];
  @override
  void initState() {
    super.initState();
    quiz = QuizMockRepository().loadQuiz();
  }

  void selectAnswer(String choice) {
    final q = quiz.questions[index];

    quiz.answers.add(Answer(question: q, answerChoice: choice));

    if (index == quiz.questions.length - 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ResultScreen(quiz: quiz)),
      );
    } else {
      setState(() {
        index++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = quiz.questions[index];

    return Scaffold(
      backgroundColor: Colors.blue,
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            margin: EdgeInsets.all(30),
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  current.title,
                  style: const TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                ...current.choices.map((choice) {
                  return Column(
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          minimumSize: const Size(200, 60),
                          elevation: 10,
                          shadowColor: Colors.deepPurple,
                        ),
                        onPressed: () {
                          selectAnswer(choice);
                        },
                        child: Text(choice),
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
