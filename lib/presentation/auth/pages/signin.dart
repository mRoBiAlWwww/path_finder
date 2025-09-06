import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_finder/common/widgets/basic_app_button.dart';
import 'package:path_finder/common/widgets/input_auth.dart';
import 'package:path_finder/core/configs/assets/app_images.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';
import 'package:path_finder/data/model/auth/signin_user_req.dart';
import 'package:path_finder/domain/usecase/auth/signin.dart';
import 'package:path_finder/domain/usecase/firebase/fetch_data_firebase.dart';
import 'package:path_finder/presentation/auth/pages/forgot_password.dart';
import 'package:path_finder/presentation/auth/pages/signup.dart';
import 'package:path_finder/presentation/auth/pages/splash_login.dart';
import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
import 'package:path_finder/service_locator.dart';

class SigninPage extends StatefulWidget {
  SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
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
                    const SizedBox(height: 120),
                    Image.asset(AppImages.logo),
                    const SizedBox(height: 30),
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
                  height: MediaQuery.of(context).size.height / 2,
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
                        _signinText(),
                        const SizedBox(height: 30),
                        InputAuthButton(
                          controller: _email,
                          hintText: "Email",
                          onChanged: (value) {
                            setState(() {});
                          },
                          icon: Icon(Icons.email, color: Color(0xFF9A9A9A)),
                        ),
                        const SizedBox(height: 10),
                        InputAuthButton(
                          controller: _password,
                          hintText: "Kata Sandi",
                          icon: Icon(Icons.lock, color: Color(0xFF9A9A9A)),
                          obscureText: _obscurePassword,
                          onChanged: (value) {
                            setState(() {});
                          },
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (BuildContext context) =>
                                        ForgotPage(),
                                  ),
                                );
                              },
                              child: Text(
                                'Lupa kata sandi?',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: "PlusJakartaSans",
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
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
                        const SizedBox(height: 5),
                        BasicAppButton(
                          onPressed: () async {
                            print('tekan');
                            var result = await sl<SigninUseCase>().call(
                              params: SigninUserReq(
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
                              (r) async {
                                _loadResults();
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (BuildContext context) =>
                                        SplashLogin(),
                                  ),
                                  (route) => false,
                                );
                              },
                            );
                          },
                          title: 'Masuk',
                          height: 55,
                          bgColor:
                              (_email.text.isEmpty || _password.text.isEmpty)
                              ? AppColors.grayTextoff
                              : null,
                        ),
                        _signupText(context),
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

  Widget _signinText() {
    return const Text(
      'Masuk',
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      textAlign: TextAlign.center,
    );
  }

  Widget _signupText(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, right: 45, left: 45),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Belum punya akun?',
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) => SignupPage(),
                ),
              );
            },
            child: Text('Daftar', style: TextStyle(color: AppColors.primary)),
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
//                                 builder: (_) => SplashLogin(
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