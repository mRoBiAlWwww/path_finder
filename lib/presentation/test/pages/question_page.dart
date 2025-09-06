import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';
import 'package:path_finder/core/widgets/appbar.dart';
import 'package:path_finder/domain/entities/test/quiz.dart';
import 'package:path_finder/presentation/test/bloc/test_page_cubit.dart';

class QuestionPage extends StatelessWidget {
  final String title;
  final int number;
  final List<QuizQuestion> listQuestions;

  QuestionPage({
    super.key,
    required this.title,
    required this.listQuestions,
    required this.number,
  });

  @override
  Widget build(BuildContext context) {
    // offset awal per section
    final List<int> startIndexes = [0, 20, 44, 69];
    final startIndex = startIndexes[number - 1];

    // state answers
    final answers = context.watch<AnswerCubit>().state.answers;

    return Scaffold(
      appBar: Appbar(
        action: false,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back_sharp),
              color: AppColors.primary,
            ),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: listQuestions.length,
              itemBuilder: (context, index) {
                final question = listQuestions[index];
                final answerIndex = startIndex + index; // index global
                return Card(
                  elevation: 0,
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${index + 1}. ${question.category}",
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                spreadRadius: 2,
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  question.question,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                ListView(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  children: List.generate(
                                    question.options.length,
                                    (index2) {
                                      // apakah option ini terpilih
                                      final selected =
                                          answers[answerIndex] ==
                                          ((number == 2 || number == 3)
                                              ? question.options[index2]
                                                    .split("= ")[1]
                                                    .trim()
                                              : question.options[index2]
                                                    .split(") ")[1]
                                                    .trim());

                                      return Container(
                                        width: 200,
                                        height: 50,
                                        margin: const EdgeInsets.symmetric(
                                          vertical: 7,
                                        ),
                                        decoration: BoxDecoration(
                                          color: selected
                                              ? AppColors.primary
                                              : Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.2,
                                              ),
                                              spreadRadius: 2,
                                              blurRadius: 6,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                        child: TextButton(
                                          style: TextButton.styleFrom(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 5,
                                            ),
                                            foregroundColor: Colors.black,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                          onPressed: () {
                                            final parsedValue =
                                                (number == 2 || number == 3)
                                                ? question.options[index2]
                                                      .split("= ")[1]
                                                      .trim()
                                                : question.options[index2]
                                                      .split(") ")[1]
                                                      .trim();

                                            context
                                                .read<AnswerCubit>()
                                                .setAnswer(
                                                  answerIndex,
                                                  parsedValue,
                                                );
                                          },
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              question.options[index2],
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: selected
                                                    ? Colors.white
                                                    : Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 50, left: 20, right: 20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF32CD32),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  elevation: 0,
                ),
                onPressed: () {
                  final answers = context
                      .read<AnswerCubit>()
                      .state
                      .answers; // konsisten!

                  final answeredCount = answers
                      .where((a) => a.isNotEmpty)
                      .length;
                  print('hasil answeredCount: $answeredCount');

                  final startIndexes = [0, 20, 44, 57];
                  final startIndex = startIndexes[number - 1];
                  final endIndex = startIndex + listQuestions.length;

                  final slice = answers.sublist(startIndex, endIndex);
                  print('slice yang dicek: $slice');

                  final allFilled = slice.every((a) => a.isNotEmpty);

                  if (allFilled) {
                    Navigator.pop(context);
                  } else {
                    Fluttertoast.showToast(
                      msg: "Mohon isi semua pertanyaan",
                      toastLength: Toast.LENGTH_LONG,
                      gravity: ToastGravity.BOTTOM,
                      backgroundColor: Colors.red,
                      textColor: Colors.white,
                      fontSize: 16.0,
                    );
                  }
                },
                child: const Text(
                  "Submit",
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// class SectionA extends StatelessWidget {
//   const SectionA({super.key});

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
//             itemCount: listQuestionss.length,
//             itemBuilder: (context, index) {
//               final globalIndex = index;
//               final question = listQuestionss[index];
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
