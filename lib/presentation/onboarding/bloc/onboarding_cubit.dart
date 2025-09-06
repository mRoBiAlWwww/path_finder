import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_finder/presentation/onboarding/bloc/onboarding_state.dart';

class IdentityCubit extends HydratedCubit<IdentityState> {
  IdentityCubit() : super(const IdentityState());

  //login/register
  void setUser({
    required String bidang,
    required String skill,
    required String target,
  }) {
    emit(IdentityState(bidang: bidang, skill: skill, target: target));
  }

  //logout
  Future<void> clearIdentity() async {
    await HydratedBloc.storage.delete(runtimeType.toString());
  }

  @override
  //dari map yg dihasilakn toMap diubah ke json untuk bisa disimpan ke storage
  IdentityState? fromJson(Map<String, dynamic> json) {
    return IdentityState.fromMap(json);
  }

  @override
  //dari json yg diambil dari storage diubah menjadi map untuk diteruskan ke fromMap
  Map<String, dynamic>? toJson(IdentityState state) {
    return state.toMap();
  }
}
