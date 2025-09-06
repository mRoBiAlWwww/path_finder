import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_finder/core/configs/assets/app_images.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';
import 'package:path_finder/presentation/auth/pages/success_trantition.dart';

class SplashSignUpPage extends StatefulWidget {
  const SplashSignUpPage({super.key});

  @override
  State<SplashSignUpPage> createState() => _SplashSignUpPageState();
}

class _SplashSignUpPageState extends State<SplashSignUpPage> {
  Timer? _timer;
  final user = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) async {
      await FirebaseAuth.instance.currentUser!.reload();
      final updatedUser = FirebaseAuth.instance.currentUser;
      if (updatedUser!.emailVerified) {
        _timer?.cancel();
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => SuccessTrantitionPage()),
          );
        }
      }
    });
  }

  void dispose() {
    _timer?.cancel();
    super.dispose();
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
              "Daftar Berhasil",
              style: TextStyle(
                fontFamily: "PlusJakartaSans",
                fontWeight: FontWeight.w700,
                fontSize: 25,
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Silahkan cek email anda untuk aktivasi akun.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "PlusJakartaSans",
                  fontWeight: FontWeight.w300,
                  fontSize: 15,
                  color: AppColors.grayText,
                ),
              ),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: () async {
                try {
                  final user = FirebaseAuth.instance.currentUser;
                  if (user != null && !user.emailVerified) {
                    await user.sendEmailVerification();
                    Fluttertoast.showToast(
                      msg: "Email verifikasi telah dikirim ulang!",
                      toastLength: Toast.LENGTH_LONG,
                      gravity: ToastGravity.BOTTOM,
                      backgroundColor: Colors.green,
                      textColor: Colors.white,
                      fontSize: 16.0,
                    );
                  }
                } catch (e) {
                  Fluttertoast.showToast(
                    msg: "Terjadi kesalahan: $e",
                    toastLength: Toast.LENGTH_LONG,
                    gravity: ToastGravity.BOTTOM,
                    backgroundColor: Colors.red,
                    textColor: Colors.white,
                    fontSize: 16.0,
                  );
                }
              },
              child: const Text(
                "Kirim ulang email",
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ElevatedButton(
//               onPressed: () async {
//                 try {
//                   final user = FirebaseAuth.instance.currentUser;
//                   if (user != null && !user.emailVerified) {
//                     await user.sendEmailVerification();
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                         content: Text("Email verifikasi telah dikirim ulang!"),
//                       ),
//                     );
//                   }
//                 } catch (e) {
//                   Fluttertoast.showToast(
//                     msg: "Terjadi kesalahan: $e",
//                     toastLength: Toast.LENGTH_LONG,
//                     gravity: ToastGravity.BOTTOM,
//                     backgroundColor: Colors.red,
//                     textColor: Colors.white,
//                     fontSize: 16.0,
//                   );
//                 }
//               },
//               child: const Text(
//                 "Kirim Ulang Email",
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),

// class SplashSignUpPage extends StatefulWidget {
//   final String fullName;
//   final String email;
//   final String password;
//   String? errorMessage;

//   SplashSignUpPage({
//     super.key,
//     required this.fullName,
//     required this.email,
//     required this.password,
//   });

//   @override
//   State<SplashSignUpPage> createState() => _SplashSignUpPageState();
// }

// class _SplashSignUpPageState extends State<SplashSignUpPage> {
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
//               "Daftar Berhasil",
//               style: TextStyle(
//                 fontFamily: "PlusJakartaSans",
//                 fontWeight: FontWeight.w700,
//                 fontSize: 25,
//               ),
//             ),
//             SizedBox(height: 10),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: Text(
//                 "Silahkan cek email anda untuk aktivasi akun.",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontFamily: "PlusJakartaSans",
//                   fontWeight: FontWeight.w300,
//                   fontSize: 15,
//                   color: AppColors.grayText,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Future<void> redirect() async {
//     var result = await sl<SignupUseCase>().call(
//       params: CreateUserReq(
//         fullName: widget.fullName,
//         email: widget.email,
//         password: widget.password,
//       ),
//     );
//     Navigator.pop(context, result);
//   }
// }
