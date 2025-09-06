import 'package:dartz/dartz.dart';
import 'package:path_finder/core/usecase/usecase.dart';
import 'package:path_finder/domain/repository/firebase/firebase.dart';
import 'package:path_finder/service_locator.dart';

class FetchDataUseCase implements UseCase<Either, String> {
  @override
  Future<Either> call({String? params}) async {
    return sl<FirebaseRepository>().fetchUsersById(params!);
  }
}
