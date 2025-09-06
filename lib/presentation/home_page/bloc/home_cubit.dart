import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_finder/data/model/gemini/career_result.dart';
import 'package:path_finder/presentation/home_page/bloc/home_state.dart';

class HomeCubit extends HydratedCubit<HomeState> {
  HomeCubit() : super(const HomeState());

  //ambil semua list
  List<ResultTest> getAllResults() {
    print("yopo lek");
    // print("yopo lek ${state.results.length}");
    return List<ResultTest>.from(state.results);
  }

  /// Tambahkan satu ResultTest ke list
  void addTest(ResultTest newTest) async {
    final updatedResults = List<ResultTest>.from(state.results);
    updatedResults.add(newTest);
    print("Emit hasil baru:");
    print("Jumlah item setelah ditambahkan: ${updatedResults.length}");
    emit(HomeState(results: updatedResults));
    print("iki piro: ${state.results.length}");
  }

  /// Ganti seluruh list ResultTest, berguna untuk fetching pertama halaman
  void setResults({required List<ResultTest> results}) {
    print("Fetch hasil baru: ${results.length}");
    emit(HomeState(results: results));
    // emit(const HomeState());
  }

  //logout
  Future<void> clearResult() async {
    await clear();
    emit(const HomeState());
  }

  @override
  HomeState? fromJson(Map<String, dynamic> json) {
    try {
      return HomeState.fromMap(json);
    } catch (_) {
      return HomeState();
    }
  }

  @override
  Map<String, dynamic>? toJson(HomeState state) {
    return state.toMap();
  }
}
