import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_finder/common/widgets/basic_app_button.dart';
import 'package:path_finder/common/widgets/input_auth.dart';
import 'package:path_finder/core/configs/assets/app_images.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';
import 'package:path_finder/data/model/auth/create_user_req.dart';
import 'package:path_finder/domain/usecase/auth/signup.dart';
import 'package:path_finder/domain/usecase/firebase/fetch_data_firebase.dart';
import 'package:path_finder/presentation/auth/pages/signin.dart';
import 'package:path_finder/presentation/auth/pages/splash_signup.dart';
import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
import 'package:path_finder/service_locator.dart';

class SignupPage extends StatefulWidget {
  SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController _fullName = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirmPassword = TextEditingController();
  String? errorMessage;
  bool _obscurePassword = true;

  Future<void> _loadResults() async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      print("ini uId");
      print(userId);
      if (userId == null) return;

      var results = await sl<FetchDataUseCase>().call(params: userId);
      if (!mounted) return;

      results.fold(
        (l) => Fluttertoast.showToast(
          msg: l,
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.BOTTOM,
          backgroundColor: Colors.red,
          textColor: Colors.white,
          fontSize: 16.0,
        ),
        (r) {
          print("berhasil");
          context.read<HomeCubit>().setResults(results: r);
        },
      );
      // await sl<CareerPopularCubit>().getCareerPopulars();
      // if (!mounted) return;
    } catch (e) {
      print("pak cik");
      print(e);
      Fluttertoast.showToast(msg: 'Gagal memuat data ${e}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Center(
        child: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    const SizedBox(height: 50),
                    Image.asset(AppImages.logo),
                    const SizedBox(height: 10),
                    Image.asset(AppImages.walk),
                  ],
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SingleChildScrollView(
                reverse: true,
                child: Container(
                  height: MediaQuery.of(context).size.height * (2 / 3),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha((0.4 * 255).toInt()),
                        offset: Offset(0, -5),
                        blurRadius: 25,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(left: 50, right: 50, bottom: 30),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _registerText(),
                        const SizedBox(height: 20),
                        InputAuthButton(
                          controller: _fullName,
                          hintText: "Nama",
                          onChanged: (value) {
                            setState(() {});
                          },
                          icon: Icon(Icons.person, color: AppColors.grayText),
                        ),
                        const SizedBox(height: 10),
                        InputAuthButton(
                          controller: _email,
                          hintText: "Email",
                          onChanged: (value) {
                            setState(() {});
                          },
                          icon: Icon(Icons.email, color: AppColors.grayText),
                        ),
                        const SizedBox(height: 10),
                        InputAuthButton(
                          controller: _password,
                          hintText: "Kata Sandi",
                          onChanged: (value) {
                            setState(() {});
                          },
                          icon: Icon(Icons.lock, color: Color(0xFF9A9A9A)),
                          obscureText: _obscurePassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Kata sandi harus mengandung 1 huruf besar, 1 huruf kecil, dan 1 karakter angka. Minimal 8 karakter.",
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.grayText,
                            fontFamily: "PlusJakartaSans",
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        const SizedBox(height: 10),
                        InputAuthButton(
                          controller: _confirmPassword,
                          hintText: "Kata Sandi",
                          onChanged: (value) {
                            setState(() {});
                          },
                          icon: Icon(Icons.lock, color: Color(0xFF9A9A9A)),
                          obscureText: _obscurePassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                        const SizedBox(height: 30),
                        (errorMessage != null
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 5),
                                    child: Text(
                                      errorMessage!,
                                      style: const TextStyle(
                                        color: Colors.red,
                                        fontSize: 14,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              )
                            : SizedBox(height: 25)),
                        const SizedBox(height: 10),
                        BasicAppButton(
                          onPressed: () async {
                            if (_password.text == _confirmPassword.text) {
                              var result = await sl<SignupUseCase>().call(
                                params: CreateUserReq(
                                  fullName: _fullName.text.toString(),
                                  email: _email.text.toString(),
                                  password: _password.text.toString(),
                                ),
                              );
                              result.fold(
                                (l) {
                                  setState(() {
                                    errorMessage = l;
                                  });
                                },
                                (r) {
                                  _loadResults();
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          const SplashSignUpPage(),
                                    ),
                                    (route) => false,
                                  );
                                },
                              );
                            } else {
                              errorMessage =
                                  "Konfirmasi kata sandi tidak sesuai";
                            }
                          },
                          title: 'Daftar',
                          height: 55,
                          bgColor:
                              (_email.text.isEmpty ||
                                  _password.text.isEmpty ||
                                  _fullName.text.isEmpty ||
                                  _confirmPassword.text.isEmpty)
                              ? AppColors.grayTextoff
                              : null,
                        ),
                        _siginText(context),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _registerText() {
    return const Text(
      'Daftar',
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
      textAlign: TextAlign.center,
    );
  }

  Widget _siginText(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, right: 35, left: 35),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Sudah memiliki akun? ',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) => SigninPage(),
                ),
              );
            },
            child: const Text('Masuk'),
          ),
        ],
      ),
    );
  }
}
// onPressed: () async {
//                             final result = await Navigator.push<Either>(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => SplashSignUpPage(
//                                   fullName: _fullName.text.toString(),
//                                   email: _email.text.toString(),
//                                   password: _password.text.toString(),
//                                 ),
//                               ),
//                             );
//                             result?.fold(
//                               (l) {
//                                 setState(() {
//                                   errorMessage = l;
//                                 });
//                               },
//                               (r) {
//                                 Navigator.pushAndRemoveUntil(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (BuildContext context) =>
//                                         HomeScreen(),
//                                   ),
//                                   (route) => false,
//                                 );
//                               },
//                             );
//                           },