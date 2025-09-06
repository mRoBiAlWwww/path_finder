import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:path_finder/common/widgets/article_slidebar.dart';
import 'package:path_finder/core/configs/assets/app_vector.dart';
import 'package:path_finder/core/widgets/appbar.dart';
import 'package:path_finder/data/model/gemini/career_result.dart';
import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
import 'package:path_finder/presentation/home_page/widget/career_recomendations.dart';
import 'package:path_finder/common/widgets/skill_resume.dart';
import 'package:path_finder/service_locator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<ResultTest> results = [];

  void initState() {
    super.initState();
    results = sl<HomeCubit>().state.results;
  }

  Future<void> _refresh() async {
    final latestResults = sl<HomeCubit>().state.results;
    print("ceking");
    print(latestResults.length.toString());

    setState(() {
      results = latestResults;
    });

    print("Jumlah hasil setelah refresh: ${results.length}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Appbar(
        logo: SvgPicture.asset(AppVectors.logo, width: 80, height: 40),
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(top: 20, bottom: 40, left: 20, right: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              CareerRecomendation(resultsState: results),
              ResumeWidget(
                stats: SvgPicture.asset(
                  AppVectors.progress,
                  width: 150,
                  height: 150,
                ),
              ),
              ArticleSlideBar(),
            ],
          ),
        ),
      ),
    );
  }
}

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: Appbar(
//         logo: SvgPicture.asset(AppVectors.logo, width: 80, height: 40),
//       ),
//       body: BlocBuilder<HomeCubit, HomeState>(
//         builder: (context, state) {
//           final state = context.watch<HomeCubit>().state;
//           return SingleChildScrollView(
//             padding: EdgeInsets.only(top: 20, bottom: 40, left: 20, right: 20),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(state.results.length.toString()),
//                 SizedBox(height: 20),
//                 CareerRecomendation(resultsState: state.results),
//                 ResumeWidget(
//                   stats: SvgPicture.asset(
//                     AppVectors.progress,
//                     width: 150,
//                     height: 150,
//                   ),
//                 ),
//                 ArticleSlideBar(),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// class HomePage extends StatelessWidget {
//   final List<ResultTest> resultsState;
//   const HomePage({super.key, required this.resultsState});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: Appbar(
//         logo: SvgPicture.asset(AppVectors.logo, width: 80, height: 40),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.only(top: 20, bottom: 40, left: 20, right: 20),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(resultsState.length.toString()),
//             SizedBox(height: 20),
//             CareerRecomendation(resultsState: resultsState),
//             ResumeWidget(
//               stats: SvgPicture.asset(
//                 AppVectors.progress,
//                 width: 150,
//                 height: 150,
//               ),
//             ),
//             ArticleSlideBar(),
//           ],
//         ),
//       ),
//     );
//   }
// }
