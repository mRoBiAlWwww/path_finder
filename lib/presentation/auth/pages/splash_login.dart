import 'dart:async';
import 'package:flutter/material.dart';
import 'package:path_finder/core/configs/assets/app_images.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';
import 'package:path_finder/presentation/widget_tree/pages/widget_tree.dart';

class SplashLogin extends StatefulWidget {
  const SplashLogin({super.key});

  @override
  State<SplashLogin> createState() => _SplashLoginState();
}

class _SplashLoginState extends State<SplashLogin> {
  // late final StreamSubscription<User?> _authSubscription;
  @override
  void initState() {
    super.initState();
    redirect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppImages.splashLoginSignup),
            SizedBox(height: 40),
            Text(
              "Berhasil masuk!",
              style: TextStyle(
                fontFamily: "PlusJakartaSans",
                fontWeight: FontWeight.w700,
                fontSize: 25,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Tunggu sebentar...",
              style: TextStyle(
                fontFamily: "PlusJakartaSans",
                fontWeight: FontWeight.w300,
                fontSize: 15,
                color: AppColors.grayText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> redirect() async {
    await Future.delayed(const Duration(seconds: 10));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (BuildContext context) => WidgetTree()),
    );
  }
}

// class SplashLogin extends StatefulWidget {
//   final String email;
//   final String password;
//   String? errorMessage;
//   SplashLogin({super.key, required this.email, required this.password});
//   @override
//   State<SplashLogin> createState() => _SplashLoginState();
// }
// class _SplashLoginState extends State<SplashLogin> {
//   @override
//   void initState() {
//     super.initState();
//     redirect();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(AppImages.splashLoginSignup),
//             SizedBox(height: 40),
//             Text(
//               "Berhasil masuk!",
//               style: TextStyle(
//                 fontFamily: "PlusJakartaSans",
//                 fontWeight: FontWeight.w700,
//                 fontSize: 25,
//               ),
//             ),
//             SizedBox(height: 10),
//             Text(
//               "Tunggu sebentar...",
//               style: TextStyle(
//                 fontFamily: "PlusJakartaSans",
//                 fontWeight: FontWeight.w300,
//                 fontSize: 15,
//                 color: AppColors.grayText,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//   Future<void> redirect() async {
//     var result = await sl<SigninUseCase>().call(
//       params: SigninUserReq(email: widget.email, password: widget.password),
//     );
//     Navigator.pop(context, result);
//   }
// }
  // @override
  // void initState() {
  //   super.initState();
  //   _authSubscription = FirebaseAuth.instance.authStateChanges().listen((user) {
  //     if (user != null) {
  //       _loadResults();
  //     } else {
  //       context.read<HomeCubit>().clearResult();
  //     }
  //   });
  //   redirect();
  // }
  // @override
  // void dispose() {
  //   _authSubscription.cancel();
  //   super.dispose();
  // }
  // Future<void> _loadResults() async {
  //   final userId = FirebaseAuth.instance.currentUser?.uid;
  //   print("hooh");
  //   final results = await sl<FetchResultCase>().call(params: userId);
  //   if (!mounted) return;
  //   results.fold(
  //     (l) => Fluttertoast.showToast(
  //       msg: l,
  //       toastLength: Toast.LENGTH_LONG,
  //       gravity: ToastGravity.BOTTOM,
  //       backgroundColor: Colors.red,
  //       textColor: Colors.white,
  //       fontSize: 16.0,
  //     ),
  //     (r) => context.read<HomeCubit>().setResults(results: r),
  //   );
  // }
