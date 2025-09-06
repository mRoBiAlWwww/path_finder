import 'package:flutter/material.dart';
import 'package:path_finder/common/widgets/basic_app_button.dart';
import 'package:path_finder/core/configs/assets/app_images.dart';
import 'package:path_finder/presentation/auth/pages/signin.dart';
import 'package:path_finder/presentation/auth/pages/signup.dart';

class SignupOrSignin extends StatelessWidget {
  const SignupOrSignin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
        child: Container(
          // decoration: BoxDecoration(color: Colors.black),
          child: Column(
            children: [
              SizedBox(height: 150),
              Image.asset(AppImages.signupOrSignin),
              SizedBox(height: 20),
              SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.only(left: 40, right: 40),
                child: Text(
                  "Siap Untuk Eksplor Karirmu?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: "PlusJakartaSans",
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(height: 40),
              Align(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    BasicAppButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SignupPage()),
                        );
                      },
                      title: 'Daftar',
                      height: 60,
                    ),
                    const SizedBox(height: 15),
                    BasicAppButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SigninPage()),
                        );
                      },
                      title: 'Masuk',
                      height: 60,
                      color: Colors.black,
                      bgColor: Colors.white,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

            // children: [
            //   Image.asset(AppImages.signupOrSignin),
            //   Text(
            //     "Siap Untuk Eksplor Karirmu?",
            //     style: TextStyle(
            //       fontFamily: "PlusJakartaSans-Bold",
            //       fontSize: 18,
            //       fontWeight: FontWeight.bold,
            //       color: Colors.black,
            //     ),
            //   ),
            //   Align(
            //     alignment: Alignment.center,
            //     child: Padding(
            //       padding: const EdgeInsets.symmetric(horizontal: 40),
            //       child: Column(
            //         mainAxisAlignment: MainAxisAlignment.center,
            //         children: [
            //           Row(
            //             children: [
            //               Expanded(
            //                 flex: 1,
            //                 child: BasicAppButton(
            //                   onPressed: () {
            //                     Navigator.push(
            //                       context,
            //                       MaterialPageRoute(
            //                         builder: (context) => SignupPage(),
            //                       ),
            //                     );
            //                   },
            //                   title: 'Register',
            //                 ),
            //               ),
            //               const SizedBox(width: 20),
            //               Expanded(
            //                 flex: 1,
            //                 child: TextButton(
            //                   onPressed: () {
            //                     Navigator.push(
            //                       context,
            //                       MaterialPageRoute(
            //                         builder: (context) => SigninPage(),
            //                       ),
            //                     );
            //                   },
            //                   child: Text(
            //                     'Sign in',
            //                     style: TextStyle(
            //                       fontWeight: FontWeight.bold,
            //                       fontSize: 16,
            //                       color: Colors.black,
            //                     ),
            //                   ),
            //                 ),
            //               ),
            //             ],
            //           ),
            //         ],
            //       ),
            //     ),
            //   ),
            // ],