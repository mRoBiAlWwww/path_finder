import 'package:path_finder/data/model/gemini/recomendation.dart';
import 'package:path_finder/data/model/gemini/user_profile.dart';
import 'package:path_finder/domain/entities/gemini/career_result.dart';
import 'package:path_finder/domain/entities/gemini/recomendation.dart';
import 'package:path_finder/domain/entities/gemini/user_profile.dart';

class ResultTest implements CareerResult {
  @override
  final UserProfile userProfile;

  @override
  final List<CareerRecommendation> recommendations;

  ResultTest({required this.userProfile, required this.recommendations});

  ResultTest.fromJson(Map<String, dynamic> json)
    : userProfile = UserProfileModel.fromJson(json["user_profile"] ?? {}),
      recommendations = (json["recommendations"] as List<dynamic>? ?? [])
          .map((e) => RecommendationModel.fromJson(e))
          .toList();
  Map<String, dynamic> toJson() => {
    'userProfile': userProfile.toJson(),
    'recommendations': recommendations.map((e) => e.toJson()).toList(),
  };
}

// class ResultTest implements CareerResult {
//   @override
//   final UserProfile userProfile;

//   @override
//   final List<CareerRecommendation> recommendations;

//   ResultTest({required this.userProfile, required this.recommendations});

//   ResultTest.fromJson(Map<String, dynamic> json)
//     : userProfile = UserProfile.fromJson(json["user_profile"] ?? {}),
//       recommendations = (json["recommendations"] as List<dynamic>? ?? [])
//           .map((e) => CareerRecommendation.fromJson(e))
//           .toList();
// }

// class UserProfile {
//   final List<String> primaryInterests;
//   final List<String> skillStrengths;
//   final List<String> skillGaps;
//   final String workStyle; //ntah string atau array
//   final String riskTolerance;
//   final String careerStage;

//   UserProfile({
//     required this.primaryInterests,
//     required this.skillStrengths,
//     required this.skillGaps,
//     required this.workStyle,
//     required this.riskTolerance,
//     required this.careerStage,
//   });

//   factory UserProfile.fromJson(Map<String, dynamic> json) {
//     return UserProfile(
//       primaryInterests: List<String>.from(json["primary_interests"] ?? []),
//       skillStrengths: List<String>.from(json["skill_strengths"] ?? []),
//       skillGaps: List<String>.from(json["skill_gaps"] ?? []),
//       workStyle: json["work_style"] ?? "",
//       riskTolerance: json["risk_tolerance"] ?? "",
//       careerStage: json["career_stage"] ?? "",
//     );
//   }
// }

// class Recommendation {
//   final String careerPath;
//   final int compatibilityScore;
//   final String reasoning;
//   final List<String> skillGaps;
//   final List<String> roadmap;

//   Recommendation({
//     required this.careerPath,
//     required this.compatibilityScore,
//     required this.reasoning,
//     required this.skillGaps,
//     required this.roadmap,
//   });

//   factory Recommendation.fromJson(Map<String, dynamic> json) {
//     return Recommendation(
//       careerPath: json["career_path"] ?? "",
//       compatibilityScore: json["compatibility_score"] ?? 0,
//       reasoning: json["reasoning"] ?? "",
//       skillGaps: List<String>.from(json["skill_gaps"] ?? []),
//       roadmap: List<String>.from(json["roadmap"] ?? []),
//     );
//   }
// }
