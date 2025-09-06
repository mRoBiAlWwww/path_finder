import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:path_finder/data/model/auth/create_user_req.dart';
import 'package:path_finder/data/model/auth/signin_user_req.dart';
import 'package:path_finder/domain/entities/auth/identity_form.dart';
import 'package:path_finder/presentation/auth/bloc/auth_cubit.dart';
import 'package:path_finder/presentation/onboarding/bloc/onboarding_cubit.dart';
import 'package:path_finder/service_locator.dart';

abstract class AuthFirebaseService {
  Future<Either> signup(CreateUserReq createUserReq);
  Future<Either> signin(SigninUserReq signinUserReq);
  Future<Either> resetPassword(String email);
  Future<Either> addIdentity(Identity identity);
}

class AuthFirebaseServiceImpl extends AuthFirebaseService {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  @override
  Future<Either> signin(SigninUserReq signinUserReq) async {
    try {
      if (signinUserReq.email.isEmpty || signinUserReq.password.isEmpty) {
        return Left("Email dan password tidak boleh kosong");
      }

      var data = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: signinUserReq.email,
        password: signinUserReq.password,
      );

      var doc = await FirebaseFirestore.instance
          .collection('Users')
          .doc(data.user!.uid)
          .get();

      sl<UserCubit>().setUser(
        userId: data.user!.uid,
        email: doc['email'],
        name: doc['name'],
      );

      return const Right('Signin was Successful');
    } on FirebaseAuthException catch (e) {
      String message = '';
      if (e.code == 'invalid-email') {
        message = 'Email tidak valid';
      } else if (e.code == 'invalid-credential') {
        message = 'Email atau password salah';
      } else if (e.code == 'user-not-found') {
        message = 'User tidak ditemukan';
      } else if (e.code == 'wrong-password') {
        message = 'Password salah';
      } else {
        message = 'Terjadi kesalahan. Coba lagi.';
      }

      return Left(message);
    }
  }

  @override
  Future<Either> signup(CreateUserReq createUserReq) async {
    final user = FirebaseAuth.instance.currentUser;
    try {
      if (createUserReq.email.isEmpty ||
          createUserReq.password.isEmpty ||
          createUserReq.fullName.isEmpty) {
        return const Left("Semua field wajib diisi");
      }
      var data = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: createUserReq.email,
        password: createUserReq.password,
      );
      firebaseFirestore.collection("Users").doc(data.user?.uid).set({
        'name': createUserReq.fullName,
        'email': data.user?.email,
      });

      sl<UserCubit>().setUser(
        userId: data.user!.uid,
        email: data.user!.email!,
        name: createUserReq.fullName,
      );

      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
        print("Email verifikasi sudah dikirim");
      }

      return const Right('Signup was Successful');
    } on FirebaseAuthException catch (e) {
      String message = '';

      if (e.code == 'weak-password') {
        message = 'The password provided is too weak';
      } else if (e.code == 'email-already-in-use') {
        message = 'An account already exists with that email.';
      }
      return Left(message);
    }
  }

  Future<Either> resetPassword(String email) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
      return Right("Link reset password sudah dikirim ke email kamu");
    } on FirebaseAuthException catch (e) {
      return left(e.message ?? "Terjadi kesalahan");
    } catch (e) {
      return Left("Terjadi kesalahan tak terduga");
    }
  }

  @override
  Future<Either> addIdentity(Identity identity) async {
    var user = firebaseAuth.currentUser;
    print("cek");
    print(user);
    String uId = user!.uid;

    try {
      await firebaseFirestore.collection("Users").doc(uId).update({
        'bidang': identity.bidang,
        'skill': identity.skill,
        'target': identity.target,
      });

      sl<IdentityCubit>().setUser(
        bidang: identity.bidang,
        skill: identity.skill,
        target: identity.target,
      );
      return Right("Data telah berhasil disimpan");
    } catch (e) {
      return Left("Data gagal disimpan: $e");
    }
  }
}
