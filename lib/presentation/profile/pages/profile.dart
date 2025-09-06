import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_finder/common/widgets/profile_button.dart';
import 'package:path_finder/core/configs/theme/app_color.dart';
import 'package:path_finder/core/usecase/save_result.dart';
import 'package:path_finder/domain/repository/firebase/firebase.dart';
import 'package:path_finder/presentation/auth/bloc/auth_cubit.dart';
import 'package:path_finder/presentation/auth/pages/signin_or_signup.dart';
import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
import 'package:path_finder/presentation/widget_tree/bloc/navigation_cubit.dart';
import 'package:path_finder/presentation/onboarding/bloc/onboarding_cubit.dart';
import 'package:path_finder/service_locator.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final userState = sl<UserCubit>().state;
    final homeCubit = sl<HomeCubit>().state;
    final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
    var user = firebaseAuth.currentUser;
    String uId = user!.uid;

    Future<void> saveCurrentTestToFirestore() async {
      final currentTest = homeCubit.results;

      final result = await sl<FirebaseRepository>().saveResult(
        SaveResultParams(userId: uId, results: currentTest),
      );

      result.fold(
        (l) => print("Gagal save: $l"),
        (r) => print("Berhasil save: $r"),
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Center(
        child: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 180),
                Text(
                  "Profile",
                  style: TextStyle(
                    fontSize: 25,
                    fontFamily: "PlusJakartaSans",
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SingleChildScrollView(
                reverse: true,
                child: Container(
                  height: MediaQuery.of(context).size.height * 7 / 10,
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
                    padding: EdgeInsets.only(left: 50, right: 50, bottom: 100),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text("Akun", style: TextStyle(fontSize: 18)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ProfileButton(
                          text: "Ubah Profile",
                          icon: Icons.lock,
                          textColor: Colors.black,
                          bgColor: Colors.white,
                          borderColor: AppColors.primary,
                          onPressed: () {
                            // aksi keluar
                          },
                        ),
                        const SizedBox(height: 10),
                        ProfileButton(
                          text: "Ubah Kata Sandi",
                          icon: Icons.lock,
                          textColor: Colors.black,
                          bgColor: Colors.white,
                          borderColor: AppColors.primary,
                          onPressed: () {
                            // aksi keluar
                          },
                        ),
                        const SizedBox(height: 10),
                        ProfileButton(
                          text: "Keluar",
                          icon: Icons.lock,
                          textColor: Colors.red,
                          bgColor: Colors.white,
                          borderColor: Colors.red,
                          onPressed: () async {
                            // Simpan dulu sebelum clear
                            await saveCurrentTestToFirestore();
                            // Clear tiap cubit
                            await HydratedBloc.storage.clear();
                            await sl<HomeCubit>().clearResult();
                            await sl<UserCubit>().clearUser();
                            await sl<IdentityCubit>().clearIdentity();
                            // Logout firebase
                            await FirebaseAuth.instance.signOut();
                            // Reset navigasi
                            context.read<NavigationCubit>().selectTab(0);
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SignupOrSignin(),
                              ),
                              (route) => false,
                            );
                          },
                        ),
                        const SizedBox(height: 40),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text("Umum", style: TextStyle(fontSize: 18)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ProfileButton(
                          text: "Pusat Bantuan",
                          icon: Icons.lock,
                          textColor: Colors.black,
                          bgColor: Colors.white,
                          borderColor: AppColors.primary,
                          onPressed: () {
                            // aksi keluar
                          },
                        ),
                        const SizedBox(height: 10),
                        ProfileButton(
                          text: "Keamanan dan Informasi",
                          icon: Icons.lock,
                          textColor: Colors.black,
                          bgColor: Colors.white,
                          borderColor: AppColors.primary,
                          onPressed: () {
                            // aksi keluar
                          },
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 145),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 125),
                  Container(
                    width: 100, // diameter lingkaran
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        // userState.name.toString[0],
                        userState.name![0].toUpperCase(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Text(
                    userState.name.toString(),
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// return Column(
    //   mainAxisAlignment: MainAxisAlignment.center,
    //   children: [
    //     Center(
    //       child: ElevatedButton(
    //         onPressed: () async {
    //           // Simpan dulu sebelum clear
    //           await saveCurrentTestToFirestore();
    //           // Clear tiap cubit
    //           await HydratedBloc.storage.clear();
    //           await sl<HomeCubit>().clearResult();
    //           await sl<UserCubit>().clearUser();
    //           await sl<IdentityCubit>().clearIdentity();
    //           // Logout firebase
    //           await FirebaseAuth.instance.signOut();
    //           // Reset navigasi
    //           context.read<NavigationCubit>().selectTab(0);
    //           Navigator.pushAndRemoveUntil(
    //             context,
    //             MaterialPageRoute(builder: (_) => const SignupOrSignin()),
    //             (route) => false,
    //           );
    //         },
    //         child: const Text('Logout'),
    //       ),
    //     ),
    //     Center(
    //       child: Column(
    //         children: [
    //           Text(userState.email.toString()),
    //           Text(homeCubit.results.length.toString()),
    //           Text(identityState.bidang.toString()),
    //           Text(identityState.skill.toString()),
    //           Text(identityState.target.toString()),
    //         ],
    //       ),
    //     ),
    //   ],
    // );
  