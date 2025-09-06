import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_finder/presentation/test/bloc/test_page_state.dart';

class AnswerCubit extends Cubit<AnswerState> {
  AnswerCubit() : super(AnswerState(answers: List.filled(77, "")));

  void setAnswer(int questionIndex, String answer) {
    print("halooo");
    final updatedAnswers = List<String>.from(state.answers);
    updatedAnswers[questionIndex] = answer;
    emit(state.copyWith(answers: updatedAnswers));
  }

  void resetAnswers() {
    emit(AnswerState(answers: List.filled(77, "")));
  }
}
