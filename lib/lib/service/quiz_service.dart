import '../model/question.dart';
import '../model/quiz.dart';
import '../model/recordAnswer.dart';

class QuizService {
  late Quiz quiz;
  List<Question> myQuestions = [];

  final List<RecordAnswer> recordAnswers = []; //store select answer

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
      id: 'Q1',
    );
    Question q2 = const Question(
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
      id: 'Q2',
    );

    myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  // record player answer
  void setRecordAnswer(String questionId, String choiceId) {
    Question? exist = getQuestionOrNull(questionId);
    if (exist == null) {
      throw Exception('Question does not exist');
    }
    recordAnswers.add(
      RecordAnswer(questionId: questionId, selectedAnswer: choiceId),
    );
  }

  String? getPlayerAnswer(String questionId) {
    for (var answer in recordAnswers) {
      if (answer.questionId == questionId) {
        return answer.selectedAnswer;
      }
    }

    return null;
  }

  //calcate correct answer
  int get totalCorrectanswer {
    int totalCorrect = 0;

    for (var question in quiz.questions) {
      String? answer = getPlayerAnswer(question.id);

      if (answer == question.goodAnswer) {
        totalCorrect++;
      }
    }

    return totalCorrect;
  }

  //get question
  Question? getQuestionOrNull(String questionId) {
    for (Question q in myQuestions) {
      if (q.id == questionId) {
        return q;
      }
    }
  }
}
