import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/bloc/quiz_event.dart';
import 'package:quiz_app/bloc/quiz_state.dart';
import 'package:quiz_app/model/answer.dart';
import 'package:quiz_app/model/question_data.dart';

class QuizBloc extends Bloc<QuizEvent,QuizState>{
  static const int questionTime = 10;
  Timer? _timer;

  final List<Question> questions = [
    Question(
        "Flutter uses which language?",
        [
          Answer("Dart", true),
          Answer('Java', false),
          Answer('Swift', false),
          Answer('Kotlin', false)
        ]
    ),
    Question(
        "State management library?",
        [
          Answer("Bloc", true),
          Answer('SQL', false),
          Answer('HTML', false),
          Answer('Firebase', false)
        ]
    ),
  ];


  QuizBloc():super(
    QuizState(index: 0, score: 0, timeLeft: questionTime, finished: false)){
      on<QuizStarted>(_onStart);
      on<TimerTicked>(_onTick);
      on<AnswerSelected>(_onAnswer);
      on<NextQuestion>(_onNext);
      on<RestartQuiz>(_onRestart);
  }

  void _onStart(QuizStarted event,Emitter emit){
    _startTimer();
  }

  void _onTick(TimerTicked event,Emitter emit){
    if(state.timeLeft >1){
      emit(state.copyWith(timeLeft: state.timeLeft-1));
    }else {
      add(NextQuestion());
    }
  }

  void _onAnswer(AnswerSelected event, Emitter emit) {
    _timer?.cancel();
    emit(state.copyWith(score: event.isCorrect ? state.score + 1 : state.score));
    add(NextQuestion());
  }


  void _onNext(NextQuestion event, Emitter emit) {
    _timer?.cancel();
    if (state.index + 1 < questions.length) {
      emit(
        QuizState(
          index: state.index + 1,
          score: state.score,
          timeLeft: questionTime,
          finished: false,
        ),
      );
      _startTimer();
    } else {
      emit(state.copyWith(finished: true));
    }
  }


  void _onRestart(RestartQuiz event, Emitter emit) {
    emit(
      QuizState(index: 0, score: 0, timeLeft: questionTime, finished: false),
    );
    _startTimer();
  }


  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      add(TimerTicked());
    });
  }


  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }

}