import 'package:flutter/material.dart';
import 'package:path_finder/core/configs/assets/app_vector.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:path_finder/presentation/auth/bloc/auth_cubit.dart';
import 'package:path_finder/presentation/auth/pages/signin_or_signup.dart';
import 'package:path_finder/presentation/widget_tree/pages/widget_tree.dart';
import 'package:path_finder/service_locator.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    redirect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: SvgPicture.asset(AppVectors.logo)));
  }

  Future<void> redirect() async {
    await Future.delayed(const Duration(seconds: 2));
    final userState = sl<UserCubit>().state;
    print(userState.email); //pemanggilan hydrate bloc

    if (userState.userId != null && userState.email != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const WidgetTree()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SignupOrSignin()),
      );
    }
  }
}
