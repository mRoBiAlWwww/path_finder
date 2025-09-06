import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_finder/common/widgets/input_auth.dart';
import 'package:path_finder/core/configs/assets/app_images.dart';
import 'package:path_finder/domain/usecase/auth/reset_password.dart';
import 'package:path_finder/service_locator.dart';

class ForgotPage extends StatelessWidget {
  ForgotPage({super.key});
  final TextEditingController _email = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 0,
            top: 100,
            right: 0,
            bottom: 50,
          ),
          child: Center(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Lupa Password?",
                      style: TextStyle(
                        fontFamily: "PlusJakartaSans",
                        fontWeight: FontWeight.w700,
                        fontSize: 25,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        // const SizedBox(height: 20),
                        Image.asset(
                          AppImages.forgotPass,
                          width: 300,
                          height: 300,
                        ),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      _forgetText(),
                      const SizedBox(height: 20),
                      InputAuthButton(
                        controller: _email,
                        hintText: "Email",
                        icon: Icon(Icons.email, color: Color(0xFF9A9A9A)),
                        onSubmitted: (value) async {
                          var reset = await sl<ResetUseCase>().call(
                            params: value,
                          );
                          reset.fold(
                            (l) {
                              Fluttertoast.showToast(
                                msg: l,
                                toastLength: Toast.LENGTH_LONG,
                                gravity: ToastGravity.BOTTOM,
                                backgroundColor: Colors.red,
                                textColor: Colors.white,
                                fontSize: 16.0,
                              );
                            },
                            (r) {
                              Fluttertoast.showToast(
                                msg: r,
                                toastLength: Toast.LENGTH_LONG,
                                gravity: ToastGravity.BOTTOM,
                                backgroundColor: Colors.green,
                                textColor: Colors.white,
                                fontSize: 16.0,
                              );
                            },
                          );
                          await Future.delayed(
                            const Duration(milliseconds: 500),
                          );
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(height: 10),
                      // BasicAppButton(
                      //   onPressed: () async {
                      //     var reset = await sl<ResetUseCase>().call(
                      //       params: _email.text,
                      //     );
                      //     reset.fold(
                      //       (l) {
                      //         Fluttertoast.showToast(
                      //           msg: l,
                      //           toastLength: Toast.LENGTH_LONG,
                      //           gravity: ToastGravity.BOTTOM,
                      //           backgroundColor: Colors.red,
                      //           textColor: Colors.white,
                      //           fontSize: 16.0,
                      //         );
                      //       },
                      //       (r) {
                      //         Fluttertoast.showToast(
                      //           msg: r,
                      //           toastLength: Toast.LENGTH_LONG,
                      //           gravity: ToastGravity.BOTTOM,
                      //           backgroundColor: Colors.green,
                      //           textColor: Colors.white,
                      //           fontSize: 16.0,
                      //         );
                      //       },
                      //     );
                      //   },
                      //   title: 'Kirim Email',
                      //   height: 55,
                      //   bgColor: (_email.text.isEmpty)
                      //       ? AppColors.grayTextoff
                      //       : null,
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _forgetText() {
  return const Text(
    'Masukkan email anda untuk reset password.',
    style: TextStyle(
      fontSize: 15,
      fontFamily: "PlusJakartaSans-Regular",
      fontWeight: FontWeight.w300,
    ),
    textAlign: TextAlign.center,
  );
}
