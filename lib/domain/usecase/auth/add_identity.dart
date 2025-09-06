import 'package:dartz/dartz.dart';
import 'package:path_finder/core/usecase/usecase.dart';
import 'package:path_finder/domain/entities/auth/identity_form.dart';
import 'package:path_finder/domain/repository/auth/auth.dart';
import 'package:path_finder/service_locator.dart';

class IdentityUseCase implements UseCase<Either, Identity> {
  @override
  Future<Either> call({Identity? params}) async {
    return sl<AuthRepository>().addIdentity(params!);
  }
}
