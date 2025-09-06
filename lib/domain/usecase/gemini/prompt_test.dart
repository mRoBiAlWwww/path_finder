import 'package:dartz/dartz.dart';
import 'package:path_finder/core/usecase/usecase.dart';
import 'package:path_finder/domain/repository/gemini/gemini.dart';
import 'package:path_finder/service_locator.dart';

class TestUseCase implements UseCase<Either, List<String>> {
  @override
  Future<Either> call({List<String>? params}) async {
    return sl<GeminiRepository>().postPrompt(params ?? []);
  }
}
