import 'package:path_finder/domain/entities/gemini/career_popular.dart';

abstract class CareerPopularState {}

class CareerPopularInitial extends CareerPopularState {}

class CareerPopularLoading extends CareerPopularState {}

class CareerPopularLoaded extends CareerPopularState {
  final List<CareerPopular> careerList;

  CareerPopularLoaded(this.careerList);
}

class CareerPopularError extends CareerPopularState {
  final String message;

  CareerPopularError(this.message);
}
