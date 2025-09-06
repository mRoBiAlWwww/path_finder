import 'package:path_finder/domain/entities/gemini/career_popular.dart';

class CareerPopularModel extends CareerPopular {
  const CareerPopularModel({
    required String nama,
    required String gajiPerbulanJt,
    required String bidang,
    required List<String> keyword,
    required List<String> skillSet,
  }) : super(
         nama: nama,
         gajiPerbulanJt: gajiPerbulanJt,
         bidang: bidang,
         keyword: keyword,
         skillSet: skillSet,
       );

  factory CareerPopularModel.fromJson(Map<String, dynamic> json) {
    return CareerPopularModel(
      nama: json['nama'],
      gajiPerbulanJt: json['gaji_perbulan_jt'],
      bidang: json['bidang'],
      keyword: List<String>.from(json['keyword']),
      skillSet: List<String>.from(json['skill_set']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "nama": nama,
      "gaji_perbulan_jt": gajiPerbulanJt,
      "bidang": bidang,
      "keyword": keyword,
      "skill_set": skillSet,
    };
  }
}
