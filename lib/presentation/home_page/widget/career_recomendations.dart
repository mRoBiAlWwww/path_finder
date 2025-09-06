import 'package:flutter/material.dart';
import 'package:path_finder/common/widgets/basic_app_button.dart';
import 'package:path_finder/core/configs/assets/app_images.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';
import 'package:path_finder/data/model/gemini/career_result.dart';
import 'package:path_finder/presentation/auth/bloc/auth_cubit.dart';
import 'package:path_finder/presentation/home_page/pages/detail_user_profile.dart';
import 'package:path_finder/presentation/onboarding/pages/onboarding_page.dart';
import 'package:path_finder/presentation/test/pages/onboarding.dart';
import 'package:path_finder/service_locator.dart';

// ignore: must_be_immutable
class CareerRecomendation extends StatelessWidget {
  late List<ResultTest> resultsState;

  CareerRecomendation({super.key, required this.resultsState});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 500, // lebar
      height: 560, // tinggi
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
            "Halo ${sl<UserCubit>().state.name},",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 5),
          resultsState.length == 0
              ? Text(
                  "Oopps, kamu belum pernah ikut test ya?",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                )
              : Text(
                  "Karir yang cocok untuk kamu adalah:",
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
          SizedBox(height: 10),
          resultsState.length == 0
              ? Column(
                  children: [
                    SizedBox(height: 10),
                    Container(
                      width: 400,
                      height: 250,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        image: DecorationImage(
                          image: AssetImage(AppImages.checklist),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Silahkan klik tombol dibawah ini untuk ke halaman test!",
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                    SizedBox(height: 20),
                    BasicAppButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => OnBoardingTestPage(),
                          ),
                        );
                      },
                      title: 'Halaman Test',
                      height: 55,
                      bgColor: Colors.white,
                      color: Colors.black,
                    ),
                  ],
                )
              : Column(
                  children: [
                    _listRecomendations(resultsState[resultsState.length - 1]),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailUserProfilePage(),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(padding: EdgeInsets.zero),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                "Lihat Detail",
                                style: TextStyle(
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.white,
                                  fontFamily: "PlusJakartaSans",
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  fontSize: 15,
                                ),
                              ),
                              SizedBox(width: 2),
                              Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

Widget _listRecomendations(ResultTest resultTest) {
  final List<String> images = ['rafiki.png', 'walk.png', 'cuate.png'];
  final List<Color> colors = [AppColors.red, AppColors.green, AppColors.yellow];
  final List<Color> colors2 = [
    AppColors.red2,
    AppColors.green2,
    AppColors.yellow2,
  ];
  return ListView.separated(
    shrinkWrap: true,
    itemBuilder: (context, index) {
      return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Container(
          height: 100,

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 5,
                ),
                child: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Image.asset(
                            "assets/images/${images[index]}",
                            width: 40,
                            height: 40,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 6,
                        child: Container(
                          width: double.infinity,
                          child: Text(
                            resultTest.recommendations[index].careerPath
                                .toString(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: "PlusJakartaSans",
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "${resultTest.recommendations[index].compatibilityScore}%",
                              style: TextStyle(
                                color: colors[index],
                                fontWeight: FontWeight.w700,
                                fontSize: 20,
                                fontFamily: "PlusJakartaSans",
                              ),
                            ),
                            Text(
                              "Match",
                              style: TextStyle(
                                fontSize: 10,
                                fontFamily: "PlusJakartaSans",
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: colors2[index],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            "${resultTest.recommendations[index].keywords[0]}",
                            style: TextStyle(
                              color: colors[index],
                              fontWeight: FontWeight.w700,
                              fontSize: 10,
                              fontFamily: "PlusJakartaSans",
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: colors2[index],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            "${resultTest.recommendations[index].keywords[1]}",
                            style: TextStyle(
                              color: colors[index],
                              fontWeight: FontWeight.w700,
                              fontSize: 10,
                              fontFamily: "PlusJakartaSans",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
      // );
    },
    separatorBuilder: (context, index) => SizedBox(height: 10),
    itemCount: resultTest.recommendations.length > 3
        ? 3
        : resultTest.recommendations.length,
  );
}
