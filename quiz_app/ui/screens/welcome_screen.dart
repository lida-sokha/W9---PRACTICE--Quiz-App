import 'package:flutter/material.dart';
import '../screens/question_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  
  void quesitonScreen(context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => QuestionScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/flutterLogo.png"),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                quesitonScreen(context);
              },
              style: ElevatedButton.styleFrom(
                elevation: 10,
                shadowColor: Colors.deepPurple,
                minimumSize: Size(200, 60),
              ),
              child: const Text("Start Quiz"),
            ),
          ],
        ),
      ),
    );
  }
}
