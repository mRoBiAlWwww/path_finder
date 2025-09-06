class AnswerState {
  final List<String> answers;

  AnswerState({required this.answers});

  AnswerState copyWith({List<String>? answers}) {
    return AnswerState(answers: answers ?? this.answers);
  }
}
