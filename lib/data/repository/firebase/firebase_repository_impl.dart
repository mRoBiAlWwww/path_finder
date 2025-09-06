import 'package:dartz/dartz.dart';
import 'package:path_finder/core/usecase/save_result.dart';
import 'package:path_finder/data/source/firebase/firebase_service.dart';
import 'package:path_finder/domain/repository/firebase/firebase.dart';
import 'package:path_finder/service_locator.dart';

class FirebaseRepositoryImpl extends FirebaseRepository {
  @override
  Future<Either> saveResult(SaveResultParams result) async {
    return await sl<FirebaseService>().saveResult(result);
  }

  @override
  Future<Either> fetchUsersById(String result) async {
    return await sl<FirebaseService>().fetchUsersById(result);
  }
}
