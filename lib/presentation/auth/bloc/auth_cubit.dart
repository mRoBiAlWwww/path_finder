import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_finder/presentation/auth/bloc/auth_state.dart';

class UserCubit extends HydratedCubit<UserState> {
  UserCubit() : super(const UserState());

  //login/register
  void setUser({
    required String userId,
    required String email,
    required String name,
  }) {
    emit(UserState(userId: userId, email: email, name: name));
  }

  //logout
  Future<void> clearUser() async {
    await HydratedBloc.storage.delete(runtimeType.toString());
  }

  @override
  //dari map yg dihasilakn toMap diubah ke json untuk bisa disimpan ke storage
  UserState? fromJson(Map<String, dynamic> json) {
    return UserState.fromMap(json);
  }

  @override
  //dari json yg diambil dari storage diubah menjadi map untuk diteruskan ke fromMap
  Map<String, dynamic>? toJson(UserState state) {
    return state.toMap();
  }
}
