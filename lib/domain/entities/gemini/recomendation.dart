class CareerRecommendation {
  final String careerPath;
  final int compatibilityScore;
  final String reasoning;
  final List<String> skillGaps;
  final List<String> roadmap;
  final List<String> keywords;

  const CareerRecommendation({
    required this.careerPath,
    required this.compatibilityScore,
    required this.reasoning,
    required this.skillGaps,
    required this.roadmap,
    required this.keywords,
  });

  Map<String, dynamic> toJson() => {
    'careerPath': careerPath,
    'compatibilityScore': compatibilityScore,
    'reasoning': reasoning,
    'skillGaps': skillGaps,
    'roadmap': roadmap,
    'keywords': keywords,
  };

  factory CareerRecommendation.fromJson(Map<String, dynamic> json) =>
      CareerRecommendation(
        careerPath: json['careerPath'],
        compatibilityScore: (json['compatibilityScore'] as num).toInt(),
        reasoning: json['reasoning'],
        skillGaps: List<String>.from(json['skillGaps']),
        roadmap: List<String>.from(json['roadmap']),
        keywords: List<String>.from(json['keywords']),
      );
}
