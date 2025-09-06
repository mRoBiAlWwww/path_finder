import 'package:dartz/dartz.dart';

abstract class GeminiRepository {
  Future<Either> postPrompt(List<String> answers);
  Future<Either> postPromptPopularCareer();
}
