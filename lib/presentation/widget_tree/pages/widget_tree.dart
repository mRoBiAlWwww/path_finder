import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';
import 'package:path_finder/presentation/home_page/pages/home_page.dart';
import 'package:path_finder/presentation/widget_tree/bloc/navigation_cubit.dart';
import 'package:path_finder/presentation/widget_tree/bloc/navigation_state.dart';
import 'package:path_finder/presentation/profile/pages/profile.dart';
import 'package:path_finder/presentation/career_popular/pages/career_popular.dart';
import 'package:path_finder/presentation/test/pages/onboarding.dart';
import 'package:path_finder/presentation/article/pages/list_article.dart';

class WidgetTree extends StatefulWidget {
  const WidgetTree({super.key});

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  final pages = [
    HomePage(),
    CareerPopularPage(),
    OnBoardingTestPage(),
    ListArticlePage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    double circleSize = 75;
    // double navBarHeight = 70;

    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        double iconSize = 40;
        double navBarHeight = 75;

        return Scaffold(
          body: Stack(
            clipBehavior: Clip.none,
            children: [
              // Body dengan padding bawah supaya konten tidak tertutup icon tengah
              Padding(
                padding: EdgeInsets.only(bottom: navBarHeight),
                child: pages[state.selectedIndex],
              ),

              // Bottom Navigation Bar custom
              Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                  child: Container(
                    height: navBarHeight,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromRGBO(0, 0, 0, 0.2),
                          spreadRadius: 2,
                          blurRadius: 10,
                          offset: Offset(0, -2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        // Destination 0
                        _buildNavIconWithLabel(
                          Icons.home,
                          0,
                          state.selectedIndex,
                          "Home",
                        ),
                        _buildNavIconWithLabel(
                          Icons.lightbulb,
                          1,
                          state.selectedIndex,
                          "Skill",
                        ),
                        SizedBox(width: iconSize), // ruang untuk icon tengah
                        _buildNavIconWithLabel(
                          Icons.menu_book,
                          3,
                          state.selectedIndex,
                          "Tips",
                        ),
                        _buildNavIconWithLabel(
                          Icons.people,
                          4,
                          state.selectedIndex,
                          "Profile",
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 70,
                left: MediaQuery.of(context).size.width / 2 - circleSize / 2,
                child: GestureDetector(
                  onTap: () {
                    context.read<NavigationCubit>().selectTab(2);
                  },
                  child: Container(
                    width: circleSize, // lingkaran biru
                    height: circleSize,
                    decoration: BoxDecoration(
                      color: AppColors.primary, // warna background biru
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromRGBO(0, 0, 0, 0.2),
                          spreadRadius: 1,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.task_outlined,
                      size: 50, // ukuran ikon di dalamnya
                      color: Colors.white, // warna ikon
                    ),
                  ),
                ),
              ),
            ],
          ),
        );

        // Helper untuk icon biasa
      },
    );
  }

  // Helper untuk icon biasa + label
  Widget _buildNavIconWithLabel(
    IconData icon,
    int index,
    int selectedIndex,
    String label,
  ) {
    return GestureDetector(
      onTap: () {
        context.read<NavigationCubit>().selectTab(index);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: selectedIndex == index ? 32 : 28,
            color: selectedIndex == index ? AppColors.primary : Colors.grey,
          ),
          // const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: selectedIndex == index ? AppColors.primary : Colors.grey,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

// class WidgetTree extends StatefulWidget {
//   const WidgetTree({super.key});

//   @override
//   State<WidgetTree> createState() => _WidgetTreeState();
// }

// class _WidgetTreeState extends State<WidgetTree> {
//   // final pages = [
//   //   HomePage(),
//   //   CareerPopularPage(),
//   //   OnboardingTestPage(),
//   //   ListArticlePage(),
//   //   ProfilePage(),
//   // ];

//   @override
//   Widget build(BuildContext context) {
//     double circleSize = 75;
//     // double navBarHeight = 70;
//     return BlocBuilder<HomeCubit, HomeState>(
//       builder: (context, homeState) {
//         return BlocBuilder<NavigationCubit, NavigationState>(
//           builder: (context, state) {
//             final pages = [
//               HomePage(resultsState: homeState.results),
//               CareerPopularPage(),
//               OnboardingTestPage(),
//               ListArticlePage(),
//               ProfilePage(),
//             ];
//             double iconSize = 40;
//             double navBarHeight = 75;

//             return Scaffold(
//               body: Stack(
//                 clipBehavior: Clip.none,
//                 children: [
//                   // Body dengan padding bawah supaya konten tidak tertutup icon tengah
//                   Padding(
//                     padding: EdgeInsets.only(bottom: navBarHeight),
//                     child: pages[state.selectedIndex],
//                   ),

//                   // Bottom Navigation Bar custom
//                   Positioned(
//                     bottom: 40,
//                     left: 0,
//                     right: 0,
//                     child: ClipRRect(
//                       borderRadius: BorderRadius.vertical(
//                         top: Radius.circular(25),
//                       ),
//                       child: Container(
//                         height: navBarHeight,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           boxShadow: [
//                             BoxShadow(
//                               color: Color.fromRGBO(0, 0, 0, 0.2),
//                               spreadRadius: 2,
//                               blurRadius: 10,
//                               offset: Offset(0, -2),
//                             ),
//                           ],
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceAround,
//                           children: [
//                             // Destination 0
//                             _buildNavIconWithLabel(
//                               Icons.home,
//                               0,
//                               state.selectedIndex,
//                               "Home",
//                             ),
//                             _buildNavIconWithLabel(
//                               Icons.lightbulb,
//                               1,
//                               state.selectedIndex,
//                               "Skill",
//                             ),
//                             SizedBox(
//                               width: iconSize,
//                             ), // ruang untuk icon tengah
//                             _buildNavIconWithLabel(
//                               Icons.menu_book,
//                               3,
//                               state.selectedIndex,
//                               "Tips",
//                             ),
//                             _buildNavIconWithLabel(
//                               Icons.people,
//                               4,
//                               state.selectedIndex,
//                               "Profile",
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     bottom: 70,
//                     left:
//                         MediaQuery.of(context).size.width / 2 - circleSize / 2,
//                     child: GestureDetector(
//                       onTap: () {
//                         context.read<NavigationCubit>().selectTab(2);
//                       },
//                       child: Container(
//                         width: circleSize, // lingkaran biru
//                         height: circleSize,
//                         decoration: BoxDecoration(
//                           color: AppColors.primary, // warna background biru
//                           shape: BoxShape.circle,
//                           boxShadow: [
//                             BoxShadow(
//                               color: Color.fromRGBO(0, 0, 0, 0.2),
//                               spreadRadius: 1,
//                               blurRadius: 6,
//                               offset: Offset(0, 2),
//                             ),
//                           ],
//                         ),
//                         child: Icon(
//                           Icons.task_outlined,
//                           size: 50, // ukuran ikon di dalamnya
//                           color: Colors.white, // warna ikon
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             );

//             // Helper untuk icon biasa
//           },
//         );
//       },
//     );
//   }

//   // Helper untuk icon biasa + label
//   Widget _buildNavIconWithLabel(
//     IconData icon,
//     int index,
//     int selectedIndex,
//     String label,
//   ) {
//     return GestureDetector(
//       onTap: () {
//         context.read<NavigationCubit>().selectTab(index);
//       },
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             icon,
//             size: selectedIndex == index ? 32 : 28,
//             color: selectedIndex == index ? AppColors.primary : Colors.grey,
//           ),
//           // const SizedBox(height: 2),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 12,
//               color: selectedIndex == index ? AppColors.primary : Colors.grey,
//               fontWeight: FontWeight.w400,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
