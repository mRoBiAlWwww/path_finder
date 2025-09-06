// import 'package:dartz/dartz.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:path_finder/domain/usecase/gemini/prompt_test.dart';
// import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
// import 'package:path_finder/presentation/test/bloc/test_page_cubit.dart';
// import 'package:path_finder/presentation/test/pages/section_A.dart';
// import 'package:path_finder/presentation/test/pages/section_B.dart';
// import 'package:path_finder/presentation/test/pages/section_C.dart';
// import 'package:path_finder/presentation/test/pages/section_D.dart';
// import 'package:path_finder/service_locator.dart';

// class StepCubit extends Cubit<int> {
//   StepCubit() : super(0);

//   void nextStep() {
//     if (state < 3) {
//       emit(state + 1);
//     }
//   }

//   void reset() => emit(0);
// }

// class TestPage extends StatelessWidget {
//   const TestPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           Expanded(
//             child: BlocBuilder<StepCubit, int>(
//               builder: (context, step) {
//                 return IndexedStack(
//                   index: step,
//                   children: [
//                     SectionAPage(),
//                     SectionBPage(),
//                     SectionCPage(),
//                     SectionDPage(),
//                   ],
//                 );
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(16),
//             child: ElevatedButton(
//               onPressed: () async {
//                 final step = context.read<StepCubit>().state;
//                 final answeredCount = context
//                     .read<AnswerCubit>()
//                     .state
//                     .answers
//                     .where((a) => a.isNotEmpty)
//                     .length;
//                 if (step < 3) {
//                   if (step == 0 && answeredCount < careerQuestions.length) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text(
//                           "Please answer all questions in Section A",
//                         ),
//                       ),
//                     );
//                     return;
//                   } else if (step == 1 &&
//                       answeredCount <
//                           careerQuestions.length + skillQuestions.length) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text(
//                           "Please answer all questions in Section B",
//                         ),
//                       ),
//                     );
//                     return;
//                   } else if (step == 2 &&
//                       answeredCount <
//                           careerQuestions.length +
//                               skillQuestions.length +
//                               softSkillQuestions.length) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text(
//                           "Please answer all questions in Section C",
//                         ),
//                       ),
//                     );
//                     return;
//                   }
//                   context.read<StepCubit>().nextStep();
//                 } else {
//                   if (answeredCount <
//                       careerQuestions.length +
//                           skillQuestions.length +
//                           softSkillQuestions.length +
//                           profileQuestions.length) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text(
//                           "Please answer all questions in Section D",
//                         ),
//                       ),
//                     );
//                     return;
//                   }
//                   var answers = context
//                       .read<AnswerCubit>()
//                       .state
//                       .answers; //hasil jawaban 58 soal

//                   Either result = await sl<TestUseCase>().call(
//                     params: answers,
//                   ); //hasil prompting 58 soal ke gemini
//                   result.fold(
//                     (l) {
//                       print("kacau");
//                       Fluttertoast.showToast(
//                         msg: l,
//                         toastLength: Toast.LENGTH_LONG,
//                         gravity: ToastGravity.BOTTOM,
//                         backgroundColor: Colors.red,
//                         textColor: Colors.white,
//                         fontSize: 16.0,
//                       );
//                     },
//                     (r) {
//                       sl<HomeCubit>().addTest(r);
//                       context.read<AnswerCubit>().resetAnswers();
//                     },
//                   );
//                 }
//               },
//               child: BlocBuilder<StepCubit, int>(
//                 builder: (context, step) {
//                   return Text(step < 3 ? "Next Section" : "Submit");
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:path_finder/domain/entities/test/quiz.dart';
// import 'package:path_finder/presentation/test/bloc/test_page_cubit.dart';
// import 'package:path_finder/presentation/test/pages/section_A.dart';
// import 'package:path_finder/presentation/test/pages/section_B.dart';
// import 'package:path_finder/presentation/test/pages/section_C.dart';

// class SectionD extends StatelessWidget {
//   const SectionD({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Widget tambahan di atas ListView
//         Padding(
//           padding: const EdgeInsets.all(16),
//           child: Text(
//             "Jawablah semua soal berikut:",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//         ),

//         Flexible(
//           fit: FlexFit.loose,
//           child: ListView.builder(
//             itemCount: profileQuestions.length,
//             itemBuilder: (context, index) {
//               final globalIndex =
//                   careerQuestions.length +
//                   skillQuestions.length +
//                   softSkillQuestions.length +
//                   index;
//               final question = profileQuestions[index];
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Soal ${index + 1}: ${question.question}"),
//                   ...List.generate(question.options.length, (optionIndex) {
//                     final option = question.options[optionIndex];
//                     return RadioListTile<String>(
//                       value: option,
//                       groupValue: context
//                           .watch<AnswerCubit>()
//                           .state
//                           .answers[globalIndex],
//                       onChanged: (value) {
//                         if (value != null) {
//                           context.read<AnswerCubit>().setAnswer(
//                             globalIndex,
//                             value,
//                           );
//                         }
//                       },
//                       title: Text(option),
//                     );
//                   }),
//                 ],
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }

// final List<QuizQuestion> profileQuestions = [
//   QuizQuestion(
//     question: "Pendidikan Terakhir\nJurusan: [Text Input]",
//     options: ["SMA/SMK", "D3/D4", "S1", "S2/S3"],
//   ),
//   QuizQuestion(
//     question: "Pengalaman Magang/Kerja\nDi bidang apa: [Text Input]",
//     options: ["Belum pernah", "1-3 bulan", "3-12 bulan", ">1 tahun"],
//   ),
//   QuizQuestion(
//     question: "Organisasi/Kepanitiaan\nPosisi terakhir: [Text Input]",
//     options: [
//       "Tidak pernah",
//       "Member aktif",
//       "Koordinator/divisi head",
//       "Pengurus inti/ketua",
//     ],
//   ),
//   QuizQuestion(
//     question: "Project/Portfolio\nDeskripsi singkat: [Text Input]",
//     options: [
//       "Belum ada",
//       "1-2 project kecil",
//       "3-5 project dengan dokumentasi",
//       "Portfolio lengkap dengan berbagai project",
//     ],
//   ),
//   QuizQuestion(
//     question: "Certifications/Courses\nYang paling relevan: [Text Input]",
//     options: [
//       "Belum pernah",
//       "1-2 course",
//       "3-5 course dengan sertifikat",
//       "Banyak course dan sertifikasi professional",
//     ],
//   ),
//   QuizQuestion(
//     question:
//         "Technical Skills Proficiency\nSkill 3: [Dropdown dari jawaban sebelumnya] → Scale 1-5",
//     options: ["1", "2", "3", "4", "5"],
//   ),
//   QuizQuestion(
//     question: "Preferred Working Hours",
//     options: [
//       "Standard 9-5",
//       "Flexible hours asal 8 jam",
//       "Shift work (malam/weekend ok)",
//       "Project-based, deadline-driven",
//     ],
//   ),
//   QuizQuestion(
//     question: "Location Preference",
//     options: [
//       "Work from office",
//       "Hybrid (2-3 hari office)",
//       "Mostly remote",
//       "Fully remote",
//     ],
//   ),
// ];

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:path_finder/domain/entities/test/quiz.dart';
// import 'package:path_finder/presentation/test/bloc/test_page_cubit.dart';
// import 'package:path_finder/presentation/test/pages/section_A.dart';
// import 'package:path_finder/presentation/test/pages/section_B.dart';
// import 'package:path_finder/presentation/test/pages/section_C.dart';

// class SectionD extends StatelessWidget {
//   const SectionD({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Widget tambahan di atas ListView
//         Padding(
//           padding: const EdgeInsets.all(16),
//           child: Text(
//             "Jawablah semua soal berikut:",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//         ),

//         Flexible(
//           fit: FlexFit.loose,
//           child: ListView.builder(
//             itemCount: profileQuestions.length,
//             itemBuilder: (context, index) {
//               final globalIndex =
//                   careerQuestions.length +
//                   skillQuestions.length +
//                   softSkillQuestions.length +
//                   index;
//               final question = profileQuestions[index];
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Soal ${index + 1}: ${question.question}"),
//                   ...List.generate(question.options.length, (optionIndex) {
//                     final option = question.options[optionIndex];
//                     return RadioListTile<String>(
//                       value: option,
//                       groupValue: context
//                           .watch<AnswerCubit>()
//                           .state
//                           .answers[globalIndex],
//                       onChanged: (value) {
//                         if (value != null) {
//                           context.read<AnswerCubit>().setAnswer(
//                             globalIndex,
//                             value,
//                           );
//                         }
//                       },
//                       title: Text(option),
//                     );
//                   }),
//                 ],
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
