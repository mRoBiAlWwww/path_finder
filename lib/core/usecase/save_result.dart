import 'package:path_finder/data/model/gemini/career_result.dart';

// class SaveResultParams {
//   final String userId;
//   final ResultTest result;

//   SaveResultParams({required this.userId, required this.result});
// }
class SaveResultParams {
  final String userId;
  final List<ResultTest> results;

  SaveResultParams({required this.userId, required this.results});
}
