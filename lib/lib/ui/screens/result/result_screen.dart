import 'package:flutter/material.dart';
import 'package:w9_practice/lib/service/quiz_service.dart';

import '../../widgets/app_button.dart';

// ignore: must_be_immutable
class ResultScreen extends StatelessWidget {
  ResultScreen({super.key, required this.onReStartPressed});

  final VoidCallback onReStartPressed;
  late QuizService quiz;
  int get score =>
      quiz.totalCorrectanswer; // To be replaced with actual score logic

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "You got $score out of ${quiz.myQuestions.length} !",
            style: const TextStyle(fontSize: 25, color: Colors.white),
          ),

          const SizedBox(height: 30),
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          ),
        ],
      ),
    );
  }
}
