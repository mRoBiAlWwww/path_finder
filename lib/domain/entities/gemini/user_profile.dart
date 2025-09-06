class UserProfile {
  final List<String> primaryInterests;
  final List<String> skillStrengths;
  final List<String> skillGaps;
  final String workStyle;
  final String riskTolerance;
  final String careerStage;

  const UserProfile({
    required this.primaryInterests,
    required this.skillStrengths,
    required this.skillGaps,
    required this.workStyle,
    required this.riskTolerance,
    required this.careerStage,
  });
  Map<String, dynamic> toJson() => {
    'primaryInterests': primaryInterests,
    'skillStrengths': skillStrengths,
    'skillGaps': skillGaps,
    'workStyle': workStyle,
    'riskTolerance': riskTolerance,
    'careerStage': careerStage,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    primaryInterests: List<String>.from(json['primaryInterests']),
    skillStrengths: List<String>.from(json['skillStrengths']),
    skillGaps: List<String>.from(json['skillGaps']),
    workStyle: json['workStyle'],
    riskTolerance: json['riskTolerance'],
    careerStage: json['careerStage'],
  );
}
