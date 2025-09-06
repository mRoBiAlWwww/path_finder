import 'package:dartz/dartz.dart';
import 'package:path_finder/data/model/auth/create_user_req.dart';
import 'package:path_finder/data/model/auth/signin_user_req.dart';
import 'package:path_finder/data/source/auth/auth_firebase_service.dart';
import 'package:path_finder/domain/entities/auth/identity_form.dart';
import 'package:path_finder/domain/repository/auth/auth.dart';
import 'package:path_finder/service_locator.dart';

class AuthRepositoryImpl extends AuthRepository {
  @override
  Future<Either> signin(SigninUserReq signinUserReq) async {
    return await sl<AuthFirebaseService>().signin(signinUserReq);
  }

  @override
  Future<Either> signup(CreateUserReq createUserReq) async {
    return await sl<AuthFirebaseService>().signup(createUserReq);
  }

  @override
  Future<Either> resetPassword(String email) async {
    return await sl<AuthFirebaseService>().resetPassword(email);
  }

  @override
  Future<Either> addIdentity(Identity identity) async {
    return await sl<AuthFirebaseService>().addIdentity(identity);
  }
}
