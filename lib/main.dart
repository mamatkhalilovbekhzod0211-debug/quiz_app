import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quiz_app/bloc/quiz_bloc.dart';
import 'package:quiz_app/bloc/quiz_event.dart';

import 'bloc/quiz_state.dart';
import 'model/answer.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Quiz App",
      theme: ThemeData(
        primaryColor: Colors.deepPurple
      ),
      home: BlocProvider(
          create: (_)=> QuizBloc()..add(QuizStarted()),
        child: const QuizScreen(),
      ),
    );
  }

}

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: BlocBuilder<QuizBloc, QuizState>(
        builder: (context, state) {
          if (state.finished) {
            return _Result(score: state.score);
          }


          final bloc = context.read<QuizBloc>();
          final question = bloc.questions[state.index];


          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _TimerBar(time: state.timeLeft),
                const SizedBox(height: 20),
                Text(question.text, style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 20),
                ...question.answers.map((a) => _AnswerButton(a)).toList(),
              ],
            ),
          );
        },
      ),
    );
  }
}



class _TimerBar extends StatelessWidget {
  final int time;
  const _TimerBar({required this.time});


  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: time / 10,
      minHeight: 10,
      backgroundColor: Colors.grey.shade300,
      color: Colors.deepPurple,
    );
  }
}




class _AnswerButton extends StatelessWidget {
  final Answer answer;
  const _AnswerButton(this.answer);


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        onPressed: () =>
            context.read<QuizBloc>().add(AnswerSelected(answer.isCorrect)),
        child: Text(answer.text),
      ),
    );
  }
}


class _Result extends StatelessWidget {
  final int score;
  const _Result({required this.score});


  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Your score: $score', style: const TextStyle(fontSize: 26)),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () =>
                context.read<QuizBloc>().add(RestartQuiz()),
            child: const Text('Restart'),
          ),
        ],
      ),
    );
  }
}

