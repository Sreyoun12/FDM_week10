import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  int currentQuestionIndex = -1; //-1 is welcom screen

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      currentQuestionIndex = 0;
    });
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    setState(() {
      currentQuestionIndex++;
    });
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    setState(() {
      currentQuestionIndex = -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final questions = widget.quizService.quiz.questions;

    Widget currentScreen;

     if (currentQuestionIndex == -1) {
      currentScreen = WelcomeScreen(
        title: widget.quizService.quiz.title,
        onStartPresssed: onStartPressed,
      );
    } else if (currentQuestionIndex < questions.length) {
      currentScreen = QuestionScreen(
        question: questions[currentQuestionIndex],  //pass current question from QizApp
        onAnswerSelected: onAnswerSelected,
      );
    } else {
      currentScreen = ResultScreen(
        onReStartPressed: onReStartPressed,
      );
    }

    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          // child: WelcomeScreen(
          //   //currenty display
          //   title: widget.quizService.quiz.title,
          //   onStartPresssed: onStartPressed,
          // ),

          child: currentScreen,
        ),
      ),
    );
  }
}
