import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:path_finder/common/widgets/skill_resume.dart';
import 'package:path_finder/core/configs/assets/app_vector.dart';
import 'package:path_finder/core/widgets/appbar.dart';
import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
import 'package:dartz/dartz.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_finder/common/helper/question/backgroundExprience.dart';
import 'package:path_finder/common/helper/question/careerQuestion.dart';
import 'package:path_finder/common/helper/question/skillQuestion.dart';
import 'package:path_finder/common/helper/question/softSkillQuestion.dart';
import 'package:path_finder/domain/usecase/gemini/prompt_test.dart';
import 'package:path_finder/presentation/test/bloc/test_page_cubit.dart';
import 'package:path_finder/presentation/test/pages/question_page.dart';
import 'package:path_finder/presentation/test/pages/number4_widget.dart';
import 'package:path_finder/service_locator.dart';

class OnBoardingTestPage extends StatelessWidget {
  const OnBoardingTestPage({super.key});

  @override
  Widget build(BuildContext context) {
    final answers = sl<AnswerCubit>().state.answers;
    final results = sl<HomeCubit>().state.results;
    final latestUserProfile = results.isNotEmpty
        ? results[results.length - 1].userProfile
        : null;
    final latestRecom = results.isNotEmpty
        ? results[results.length - 1].recommendations
        : null;

    final skillGapsLength = latestUserProfile?.skillGaps.length ?? 0;
    final roadmapLength = (latestRecom?.isNotEmpty ?? false)
        ? latestRecom!.last.roadmap.length
        : 0;

    return Scaffold(
      appBar: Appbar(
        logo: SvgPicture.asset(AppVectors.logo, width: 80, height: 40),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 500, // lebar
                height: 415, // tinggi
                padding: EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 30,
                ), // jarak isi ke tepi
                margin: EdgeInsets.symmetric(vertical: 10), // jarak luar
                alignment: Alignment.center, // posisi child
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF3624A9), Color(0xFF6B85D8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20), // sudut melengkung
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha((0.4 * 255).toInt()),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Kerjakan Soal",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 20),
                    // tombol ke Section A
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: (answers[19].isNotEmpty
                              ? Colors.green
                              : Colors.white), //atur disini
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => QuestionPage(
                                title: "A. Career Interest & Work Environment",
                                listQuestions: careerQuestions,
                                number: 1,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "A. Career Interest & Work Environment",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: (answers[19].isNotEmpty
                                      ? Colors.white
                                      : Colors.black), //atur di sini juga
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    // tombol ke Section B
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: (answers[44].isNotEmpty
                              ? Colors.green
                              : Colors.white),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => QuestionPage(
                                title: "B. Hard Skills Assesment",
                                listQuestions: skillQuestions,
                                number: 2,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "B. Hard Skills Assesment",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: (answers[44].isNotEmpty
                                      ? Colors.white
                                      : Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    // tombol ke Section C
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: (answers[57].isNotEmpty
                              ? Colors.green
                              : Colors.white),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => QuestionPage(
                                title: "C. Soft Skil & Work Style",
                                listQuestions: softSkillQuestions,
                                number: 3,
                              ),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "C. Soft Skills & Work Style",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: (answers[57].isNotEmpty
                                      ? Colors.white
                                      : Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    //tombol ke Section D
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: (answers[63].isNotEmpty
                            ? Colors.green
                            : Colors.white),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => Number4Widget(
                              title: "D. Soft Skills & Work Style",
                              listQuestions: backgroundExperience,
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "D. Background & Experience",
                              style: TextStyle(
                                fontSize: 15,
                                color: (answers[63].isNotEmpty
                                    ? Colors.white
                                    : Colors.black),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF32CD32),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          elevation: 0,
                        ),
                        onPressed: () async {
                          var answers = context
                              .read<AnswerCubit>()
                              .state
                              .answers;

                          Either result = await sl<TestUseCase>().call(
                            params: answers,
                          );
                          result.fold(
                            (l) {
                              print("kacau");
                              Fluttertoast.showToast(
                                msg: l,
                                toastLength: Toast.LENGTH_LONG,
                                gravity: ToastGravity.BOTTOM,
                                backgroundColor: Colors.red,
                                textColor: Colors.white,
                                fontSize: 16.0,
                              );
                            },
                            (r) {
                              sl<HomeCubit>().addTest(r);
                              context.read<AnswerCubit>().resetAnswers();
                            },
                          );
                        },
                        child: const Text(
                          "Submit",
                          style: TextStyle(fontSize: 15, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                  ],
                ),
              ),
              ResumeWidget(
                stats: SvgPicture.asset(
                  AppVectors.nonProgress,
                  width: 150,
                  height: 150,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    "Skill yang Perlu Diasah",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.start,
                      spacing: 8,
                      runSpacing: 8,
                      children: List.generate(skillGapsLength, (index) {
                        final data = latestUserProfile?.skillGaps[index];
                        print('Skill gap ke-$index: $data');
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            data ?? "",
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    "Roadmap Pelatihan dan Pembelajaran",
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 25),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Wrap(
                      spacing: 8,
                      children: List.generate(roadmapLength, (index) {
                        final data = latestRecom?.last.roadmap[index];
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            data ?? "",
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// class OnboardingTestPage extends StatelessWidget {
//   const OnboardingTestPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: Appbar(
//         logo: SvgPicture.asset(AppVectors.logo, width: 80, height: 40),
//       ),
//       body: BlocBuilder<HomeCubit, HomeState>(
//         builder: (context, state) {
//           return SingleChildScrollView(
//             padding: EdgeInsets.only(top: 20, bottom: 40, left: 20, right: 20),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 SizedBox(height: 20),
//                 BoxOnboarding(),
//                 ResumeWidget(
//                   stats: SvgPicture.asset(
//                     AppVectors.nonProgress,
//                     width: 150,
//                     height: 150,
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
