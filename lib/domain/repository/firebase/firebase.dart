import 'package:dartz/dartz.dart';
import 'package:path_finder/core/usecase/save_result.dart';

abstract class FirebaseRepository {
  Future<Either> saveResult(SaveResultParams result);
  Future<Either> fetchUsersById(String userId);
}
