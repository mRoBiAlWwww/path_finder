import 'package:dartz/dartz.dart';
import 'package:path_finder/data/source/gemini/gemini_service.dart';
import 'package:path_finder/domain/repository/gemini/gemini.dart';
import 'package:path_finder/service_locator.dart';

class GeminiRepositoryImpl extends GeminiRepository {
  @override
  Future<Either> postPrompt(List<String> answers) async {
    return await sl<GeminiService>().postPrompt(answers);
  }

  Future<Either> postPromptPopularCareer() async {
    return await sl<GeminiService>().postPromptPopularCareer();
  }
}
