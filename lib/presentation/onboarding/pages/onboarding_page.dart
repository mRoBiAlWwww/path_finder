import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_finder/common/widgets/basic_app_button.dart';
import 'package:path_finder/common/widgets/input_auth.dart';
import 'package:path_finder/core/configs/assets/app_images.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';
import 'package:path_finder/data/model/auth/identity_form.dart';
import 'package:path_finder/domain/usecase/auth/add_identity.dart';
import 'package:path_finder/presentation/widget_tree/pages/widget_tree.dart';
import 'package:path_finder/service_locator.dart';

class OnBoardingPage extends StatefulWidget {
  OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  final TextEditingController _bidang = TextEditingController();
  final TextEditingController _skill = TextEditingController();
  final TextEditingController _target = TextEditingController();
  String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Center(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50),
              child: Column(
                children: [
                  const SizedBox(height: 70),
                  Image.asset(AppImages.logo),
                  const SizedBox(height: 30),
                  Text(
                    "Identifikasi Target Anda",
                    style: TextStyle(
                      fontFamily: "PlusJakartaSans",
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Lengkapi data berikut untuk memudahkan analisis kami ",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: "PlusJakartaSans",
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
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
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "Bidang yang Diminati",
                              style: TextStyle(
                                fontFamily: "PlusJakartaSans",
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        InputAuthButton(
                          controller: _bidang,
                          onChanged: (value) {
                            setState(() {});
                          },
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "Skill yang Dikuasai",
                              style: TextStyle(
                                fontFamily: "PlusJakartaSans",
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        InputAuthButton(
                          controller: _skill,
                          onChanged: (value) {
                            setState(() {});
                          },
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Target Pekerjaan",
                                  style: TextStyle(
                                    fontFamily: "PlusJakartaSans",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  "*Optional",
                                  style: TextStyle(
                                    fontFamily: "PlusJakartaSans",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        InputAuthButton(
                          controller: _target,
                          onChanged: (value) {
                            setState(() {});
                          },
                        ),
                        const SizedBox(height: 10),
                        (errorMessage != null
                            ? Text(
                                errorMessage!,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 14,
                                ),
                              )
                            : SizedBox(height: 25)),
                        const SizedBox(height: 10),
                        BasicAppButton(
                          onPressed: () async {
                            if (_bidang.text.isNotEmpty &&
                                _skill.text.isNotEmpty) {
                              var result = await sl<IdentityUseCase>().call(
                                params: IdentityModel(
                                  bidang: _bidang.text.toString(),
                                  skill: _skill.text.toString(),
                                  target: _target.text.toString(),
                                ),
                              );
                              result.fold(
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
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (BuildContext context) =>
                                          const WidgetTree(),
                                    ),
                                    (route) => false,
                                  );
                                },
                              );
                            } else {
                              "Mohon lengkapi bidang minat dan keahlian yang Anda kuasai!";
                            }
                          },
                          title: 'Simpan',
                          height: 55,
                          bgColor:
                              (_bidang.text.isEmpty ||
                                  _skill.text.isEmpty ||
                                  _target.text.isEmpty)
                              ? AppColors.grayTextoff
                              : null,
                        ),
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
}
