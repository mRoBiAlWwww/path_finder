import 'package:flutter/material.dart';
import 'package:path_finder/core/configs/assets/app_images.dart';
import 'package:path_finder/presentation/onboarding/pages/onboarding_page.dart';

class SuccessTrantitionPage extends StatefulWidget {
  const SuccessTrantitionPage({super.key});

  @override
  State<SuccessTrantitionPage> createState() => _SuccessTrantitionPageState();
}

class _SuccessTrantitionPageState extends State<SuccessTrantitionPage> {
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                "Mohon lakukan pengisian form berikut!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "PlusJakartaSans",
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Future<void> redirect() async {
    await Future.delayed(const Duration(seconds: 3));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (BuildContext context) => OnBoardingPage()),
    );
  }
}
