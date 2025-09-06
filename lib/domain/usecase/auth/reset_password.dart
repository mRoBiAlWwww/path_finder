import 'package:dartz/dartz.dart';
import 'package:path_finder/core/usecase/usecase.dart';
import 'package:path_finder/domain/repository/auth/auth.dart';
import 'package:path_finder/service_locator.dart';

class ResetUseCase implements UseCase<Either, String> {
  @override
  Future<Either> call({String? params}) async {
    return sl<AuthRepository>().resetPassword(params!);
  }
}
