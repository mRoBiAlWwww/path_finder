import 'package:path_finder/domain/entities/auth/identity_form.dart';

class IdentityModel extends Identity {
  IdentityModel({
    required String bidang,
    required String skill,
    required String target,
  }) : super(bidang: bidang, skill: skill, target: target);

  factory IdentityModel.fromJson(Map<String, dynamic> json) {
    return IdentityModel(
      bidang: json["bidang"] ?? "",
      skill: json["skill"] ?? "",
      target: json["target"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {"bidang": bidang, "skill": skill, "target": target};
  }
}
