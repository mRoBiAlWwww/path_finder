import 'package:dartz/dartz.dart';
import 'package:path_finder/data/model/auth/create_user_req.dart';
import 'package:path_finder/data/model/auth/signin_user_req.dart';
import 'package:path_finder/domain/entities/auth/identity_form.dart';

abstract class AuthRepository {
  Future<Either> signup(CreateUserReq createUserReq);
  Future<Either> signin(SigninUserReq signinUserReq);
  Future<Either> resetPassword(String email);
  Future<Either> addIdentity(Identity identity);
}
