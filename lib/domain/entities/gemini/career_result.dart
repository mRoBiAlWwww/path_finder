import 'package:path_finder/domain/entities/gemini/recomendation.dart';
import 'package:path_finder/domain/entities/gemini/user_profile.dart';

class CareerResult {
  final UserProfile userProfile;
  final List<CareerRecommendation> recommendations;

  const CareerResult({
    required this.userProfile,
    required this.recommendations,
  });
}
