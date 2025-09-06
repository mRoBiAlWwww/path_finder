import 'package:path_finder/domain/entities/gemini/recomendation.dart';

class RecommendationModel extends CareerRecommendation {
  const RecommendationModel({
    required String careerPath,
    required int compatibilityScore,
    required String reasoning,
    required List<String> skillGaps,
    required List<String> roadmap,
    required List<String> keywords,
  }) : super(
         careerPath: careerPath,
         compatibilityScore: compatibilityScore,
         reasoning: reasoning,
         skillGaps: skillGaps,
         roadmap: roadmap,
         keywords: keywords,
       );

  factory RecommendationModel.fromJson(Map<String, dynamic> json) {
    return RecommendationModel(
      careerPath: json["career_path"] ?? "",
      compatibilityScore: json["compatibility_score"] ?? 0,
      reasoning: json["reasoning"] ?? "",
      skillGaps: List<String>.from(json["skill_gaps"] ?? []),
      roadmap: List<String>.from(json["roadmap"] ?? []),
      keywords: List<String>.from(json["keywords"] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "career_path": careerPath,
      "compatibility_score": compatibilityScore,
      "reasoning": reasoning,
      "skill_gaps": skillGaps,
      "roadmap": roadmap,
      "keywords": keywords,
    };
  }
}
