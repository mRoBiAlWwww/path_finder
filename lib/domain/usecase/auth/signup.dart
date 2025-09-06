import 'package:dartz/dartz.dart';
import 'package:path_finder/core/usecase/usecase.dart';
import 'package:path_finder/data/model/auth/create_user_req.dart';
import 'package:path_finder/domain/repository/auth/auth.dart';
import 'package:path_finder/service_locator.dart';

class SignupUseCase implements UseCase<Either, CreateUserReq> {
  @override
  Future<Either> call({CreateUserReq? params}) async {
    return sl<AuthRepository>().signup(params!);
  }
}
