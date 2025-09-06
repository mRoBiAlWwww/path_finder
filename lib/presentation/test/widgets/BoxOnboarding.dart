// import 'package:flutter/material.dart';
// import 'package:path_finder/common/widgets/basic_app_button.dart';
// import 'package:path_finder/core/configs/assets/app_images.dart';
// import 'package:path_finder/presentation/auth/bloc/auth_cubit.dart';
// import 'package:path_finder/presentation/test/pages/sub_onboarding.dart';
// import 'package:path_finder/service_locator.dart';

// class BoxOnboarding extends StatelessWidget {
//   BoxOnboarding({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 500, // lebar
//       height: 460, // tinggi
//       padding: EdgeInsets.symmetric(
//         vertical: 20,
//         horizontal: 30,
//       ), // jarak isi ke tepi
//       alignment: Alignment.center, // posisi child
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Color(0xFF3624A9), Color(0xFF6B85D8)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20), // sudut melengkung
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withAlpha((0.4 * 255).toInt()),
//             spreadRadius: 2,
//             blurRadius: 8,
//             offset: Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Halo ${sl<UserCubit>().state.name},",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 22,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//           SizedBox(height: 10),
//           Text(
//             "Ikuti tes dibawah ini untuk melihat karir yang cocok untuk kamu.",
//             // textAlign: TextAlign.center,
//             style: TextStyle(color: Colors.white, fontSize: 15),
//           ),
//           SizedBox(height: 30),
//           Center(child: Image.asset(AppImages.test, width: 241, height: 171)),
//           SizedBox(height: 30),
//           Text(
//             "Klik ikuti test dibawah sini yaa!",
//             style: TextStyle(color: Colors.white, fontSize: 15),
//           ),
//           SizedBox(height: 20),
//           BasicAppButton(
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => SubboardingTestPage()),
//               );
//             },
//             title: 'Ikuti Test',
//             height: 55,
//             bgColor: Colors.white,
//             color: Colors.black,
//             icon: Icon(Icons.task_outlined, color: Colors.black, size: 20),
//           ),
//         ],
//       ),
//     );
//   }
// }
