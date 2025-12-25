abstract class QuizEvent {}

class QuizStarted extends QuizEvent {}
class AnswerSelected extends QuizEvent {
  final bool isCorrect;
  AnswerSelected(this.isCorrect);
}

class NextQuestion extends QuizEvent {

}

class TimerTicked extends QuizEvent {}

class RestartQuiz extends QuizEvent {}
