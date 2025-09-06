import 'package:path_finder/domain/entities/gemini/user_profile.dart';

class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required List<String> primaryInterests,
    required List<String> skillStrengths,
    required List<String> skillGaps,
    required String workStyle,
    required String riskTolerance,
    required String careerStage,
  }) : super(
         primaryInterests: primaryInterests,
         skillStrengths: skillStrengths,
         skillGaps: skillGaps,
         workStyle: workStyle,
         riskTolerance: riskTolerance,
         careerStage: careerStage,
       );

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      primaryInterests: List<String>.from(json["primary_interests"] ?? []),
      skillStrengths: List<String>.from(json["skill_strengths"] ?? []),
      skillGaps: List<String>.from(json["skill_gaps"] ?? []),
      workStyle: json["work_style"] ?? "",
      riskTolerance: json["risk_tolerance"] ?? "",
      careerStage: json["career_stage"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "primary_interests": primaryInterests,
      "skill_strengths": skillStrengths,
      "skill_gaps": skillGaps,
      "work_style": workStyle,
      "risk_tolerance": riskTolerance,
      "career_stage": careerStage,
    };
  }
}
