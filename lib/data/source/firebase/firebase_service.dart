import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:path_finder/core/usecase/save_result.dart';
import 'package:path_finder/data/model/gemini/career_result.dart';
import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
import 'package:path_finder/presentation/onboarding/bloc/onboarding_cubit.dart';
import 'package:path_finder/service_locator.dart';

abstract class FirebaseService {
  Future<Either> saveResult(SaveResultParams result);
  Future<Either> fetchUsersById(String userId);
}

class FirebaseServiceImpl extends FirebaseService {
  final FirebaseFirestore firebaseFirestore;
  FirebaseServiceImpl(this.firebaseFirestore);

  @override
  Future<Either> saveResult(SaveResultParams result) async {
    try {
      final docRef = firebaseFirestore.collection("Users").doc(result.userId);

      final newResults = result.results
          .map(
            (r) => {
              "user_profile": {
                "primary_interests": r.userProfile.primaryInterests,
                "skill_strengths": r.userProfile.skillStrengths,
                "skill_gaps": r.userProfile.skillGaps,
                "work_style": r.userProfile.workStyle,
                "risk_tolerance": r.userProfile.riskTolerance,
                "career_stage": r.userProfile.careerStage,
              },
              "recommendations": r.recommendations
                  .map(
                    (rec) => {
                      "career_path": rec.careerPath,
                      "compatibility_score": rec.compatibilityScore,
                      "reasoning": rec.reasoning,
                      "skill_gaps": rec.skillGaps,
                      "roadmap": rec.roadmap,
                      "keywords": rec.keywords,
                    },
                  )
                  .toList(),
            },
          )
          .toList();

      await docRef.set({"career_results": newResults}, SetOptions(merge: true));

      return Right("success");
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either> fetchUsersById(String userId) async {
    print("masuk pak eko");
    try {
      final docSnapshot = await firebaseFirestore
          .collection("Users")
          .doc(userId)
          .get();

      if (!docSnapshot.exists) return Right([]);

      final data = docSnapshot.data();
      if (data == null || data['career_results'] == null) {
        print("kosongan");
        return Right([]);
      } else {
        print("ngga kosong");
      }

      final List<dynamic> results = data['career_results'];

      print(results.length);
      final List<ResultTest> resultTests = results
          .map((r) => ResultTest.fromJson(r as Map<String, dynamic>))
          .toList();

      sl<HomeCubit>().setResults(results: resultTests);
      sl<IdentityCubit>().setUser(
        bidang: data['bidang'],
        skill: data['skill'],
        target: data['target'],
      );

      return Right(resultTests);
    } catch (e) {
      print("jancok error");
      return Left(e.toString());
    }
  }
}

      // await firestore.collection("career_results").doc(result.userId).set({
      // await firebaseFirestore
      //     .collection("Users")
      //     .doc(result.userId)
      //     .collection("career_results")
      //     .doc("result_${DateTime.now().millisecondsSinceEpoch}")
      //     .set({
      //       "user_profile": {
      //         "primary_interests": result.result.userProfile.primaryInterests,
      //         "skill_strengths": result.result.userProfile.skillStrengths,
      //         "skill_gaps": result.result.userProfile.skillGaps,
      //         "work_style": result.result.userProfile.workStyle,
      //         "risk_tolerance": result.result.userProfile.riskTolerance,
      //         "career_stage": result.result.userProfile.careerStage,
      //       },
      //       "recommendations": result.result.recommendations
      //           .map(
      //             (rec) => {
      //               "career_path": rec.,
      //               "compatibility_score": rec.compatibilityScore,
      //               "reasoning": rec.reasoning,
      //               "skill_gaps": rec.skillGaps,
      //               "roadmap": rec.roadmap,
      //             },
      //           )
      //           .toList(),
      //     });

  // Future<Either> saveResult(SaveResultParams result) async {
  //   try {
  //     for (var r in result.results) {
  //       await firebaseFirestore
  //           .collection("Users")
  //           .doc(result.userId)
  //           .collection("career_results")
  //           .doc(result.userId)
  //           .set({
  //             "user_profile": {
  //               "primary_interests": r.userProfile.primaryInterests,
  //               "skill_strengths": r.userProfile.skillStrengths,
  //               "skill_gaps": r.userProfile.skillGaps,
  //               "work_style": r.userProfile.workStyle,
  //               "risk_tolerance": r.userProfile.riskTolerance,
  //               "career_stage": r.userProfile.careerStage,
  //             },
  //             "recommendations": r.recommendations
  //                 .map(
  //                   (rec) => {
  //                     "career_path": rec.careerPath,
  //                     "compatibility_score": rec.compatibilityScore,
  //                     "reasoning": rec.reasoning,
  //                     "skill_gaps": rec.skillGaps,
  //                     "roadmap": rec.roadmap,
  //                   },
  //                 )
  //                 .toList(),
  //           });
  //     }
  //     return Right("success");
  //   } catch (e) {
  //     return Left(e.toString());
  //   }
  // }