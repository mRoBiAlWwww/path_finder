import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_finder/domain/usecase/gemini/prompt_popular_career.dart';
import 'package:path_finder/presentation/career_popular/bloc/popular_career_state.dart';
import 'package:path_finder/service_locator.dart';

class CareerPopularCubit extends Cubit<CareerPopularState> {
  CareerPopularCubit() : super(CareerPopularLoading());

  Future<void> getCareerPopulars() async {
    final result = await sl<PopularCareerUseCase>().call();
    print("tak bergeming");
    result.fold(
      (failure) {
        emit(CareerPopularError(failure?.message ?? "Gagal memuat data"));
      },
      (careerList) {
        emit(CareerPopularLoaded(careerList));
      },
    );
  }
}
