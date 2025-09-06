// import 'package:dartz/dartz.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:path_finder/common/helper/question/backgroundExprience.dart';
// import 'package:path_finder/common/helper/question/careerQuestion.dart';
// import 'package:path_finder/common/helper/question/skillQuestion.dart';
// import 'package:path_finder/common/helper/question/softSkillQuestion.dart';
// import 'package:path_finder/core/configs/assets/app_vector.dart';
// import 'package:path_finder/core/widgets/appbar.dart';
// import 'package:path_finder/domain/usecase/gemini/prompt_test.dart';
// import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
// import 'package:path_finder/presentation/test/bloc/test_page_cubit.dart';
// import 'package:path_finder/presentation/test/pages/question_page.dart';
// import 'package:path_finder/presentation/test/widgets/number4_widget.dart';
// import 'package:path_finder/service_locator.dart';

// class SubboardingTestPage extends StatelessWidget {
//   const SubboardingTestPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final answers = sl<AnswerCubit>().state.answers;
//     return Scaffold(
//       appBar: Appbar(
//         logo: SvgPicture.asset(AppVectors.logo, width: 80, height: 40),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Container(
//               width: 500, // lebar
//               height: 415, // tinggi
//               padding: EdgeInsets.symmetric(
//                 vertical: 20,
//                 horizontal: 30,
//               ), // jarak isi ke tepi
//               margin: EdgeInsets.symmetric(vertical: 10), // jarak luar
//               alignment: Alignment.center, // posisi child
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Color(0xFF3624A9), Color(0xFF6B85D8)],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: BorderRadius.circular(20), // sudut melengkung
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withAlpha((0.4 * 255).toInt()),
//                     spreadRadius: 2,
//                     blurRadius: 8,
//                     offset: Offset(0, 5),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     "Kerjakan Soal",
//                     style: TextStyle(
//                       fontWeight: FontWeight.w700,
//                       color: Colors.white,
//                       fontSize: 20,
//                     ),
//                   ),
//                   SizedBox(height: 20),
//                   // tombol ke Section A
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: (answers[19].isNotEmpty
//                             ? Colors.green
//                             : Colors.white), //atur disini
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                       ),
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => QuestionPage(
//                               title: "A. Career Interest & Work Environment",
//                               listQuestions: careerQuestions,
//                               number: 1,
//                             ),
//                           ),
//                         );
//                       },
//                       child: Padding(
//                         padding: const EdgeInsets.only(left: 20),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             Text(
//                               "A. Career Interest & Work Environment",
//                               style: TextStyle(
//                                 fontSize: 15,
//                                 color: (answers[19].isNotEmpty
//                                     ? Colors.white
//                                     : Colors.black), //atur di sini juga
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   // tombol ke Section B
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: (answers[44].isNotEmpty
//                             ? Colors.green
//                             : Colors.white),
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                       ),
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => QuestionPage(
//                               title: "B. Hard Skills Assesment",
//                               listQuestions: skillQuestions,
//                               number: 2,
//                             ),
//                           ),
//                         );
//                       },
//                       child: Padding(
//                         padding: const EdgeInsets.only(left: 20),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             Text(
//                               "B. Hard Skills Assesment",
//                               style: TextStyle(
//                                 fontSize: 15,
//                                 color: (answers[44].isNotEmpty
//                                     ? Colors.white
//                                     : Colors.black),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   // tombol ke Section C
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: (answers[57].isNotEmpty
//                             ? Colors.green
//                             : Colors.white),
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                       ),
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => QuestionPage(
//                               title: "C. Soft Skil & Work Style",
//                               listQuestions: softSkillQuestions,
//                               number: 3,
//                             ),
//                           ),
//                         );
//                       },
//                       child: Padding(
//                         padding: const EdgeInsets.only(left: 20),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             Text(
//                               "C. Soft Skills & Work Style",
//                               style: TextStyle(
//                                 fontSize: 15,
//                                 color: (answers[57].isNotEmpty
//                                     ? Colors.white
//                                     : Colors.black),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   //tombol ke Section D
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: (answers[63].isNotEmpty
//                           ? Colors.green
//                           : Colors.white),
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                     ),
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => Number4Widget(
//                             title: "D. Soft Skills & Work Style",
//                             listQuestions: backgroundExperience,
//                           ),
//                         ),
//                       );
//                     },
//                     child: Padding(
//                       padding: const EdgeInsets.only(left: 20),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           Text(
//                             "D. Background & Experience",
//                             style: TextStyle(
//                               fontSize: 15,
//                               color: (answers[63].isNotEmpty
//                                   ? Colors.white
//                                   : Colors.black),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF32CD32),
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         elevation: 0,
//                       ),
//                       onPressed: () async {
//                         var answers = context.read<AnswerCubit>().state.answers;

//                         Either result = await sl<TestUseCase>().call(
//                           params: answers,
//                         );
//                         result.fold(
//                           (l) {
//                             print("kacau");
//                             Fluttertoast.showToast(
//                               msg: l,
//                               toastLength: Toast.LENGTH_LONG,
//                               gravity: ToastGravity.BOTTOM,
//                               backgroundColor: Colors.red,
//                               textColor: Colors.white,
//                               fontSize: 16.0,
//                             );
//                           },
//                           (r) {
//                             sl<HomeCubit>().addTest(r);
//                             context.read<AnswerCubit>().resetAnswers();
//                           },
//                         );
//                       },
//                       child: const Text(
//                         "Submit",
//                         style: TextStyle(fontSize: 15, color: Colors.white),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
