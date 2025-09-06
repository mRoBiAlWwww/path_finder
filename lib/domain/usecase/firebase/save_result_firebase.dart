import 'package:dartz/dartz.dart';
import 'package:path_finder/core/usecase/save_result.dart';
import 'package:path_finder/core/usecase/usecase.dart';
import 'package:path_finder/domain/repository/firebase/firebase.dart';
import 'package:path_finder/service_locator.dart';

class SaveResultCase implements UseCase<Either, SaveResultParams> {
  @override
  Future<Either> call({SaveResultParams? params}) async {
    return sl<FirebaseRepository>().saveResult(params!);
  }
}
