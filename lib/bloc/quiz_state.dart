class QuizState {
  final int index;
  final int score;
  final int timeLeft;
  final bool finished;

  QuizState({
    required this.index,
    required this.score,
    required this.timeLeft,
    required this.finished
});

  QuizState copyWith({
    int? index,
    int? score,
    int? timeLeft,
    bool? finished,
}){
    return QuizState(
        index: index ??this.index,
        score: score ?? this.score,
        timeLeft: timeLeft ?? this.timeLeft,
        finished: finished ?? this.finished
    );
  }

}