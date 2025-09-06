import 'package:dartz/dartz.dart';
import 'package:path_finder/core/usecase/usecase.dart';
import 'package:path_finder/domain/repository/gemini/gemini.dart';
import 'package:path_finder/service_locator.dart';

class PopularCareerUseCase implements UseCase<Either, NoParams> {
  @override
  Future<Either> call({NoParams? params}) async {
    return sl<GeminiRepository>().postPromptPopularCareer();
  }
}
