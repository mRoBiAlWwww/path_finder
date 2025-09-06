import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:path_finder/data/model/gemini/career_result.dart';

class HomeState {
  final List<ResultTest> results;

  const HomeState({this.results = const []});

  Map<String, dynamic> toMap() => {
    'results': results.map((e) => e.toJson()).toList(),
  };

  factory HomeState.fromMap(Map<String, dynamic> map) {
    final list = map['results'] as List<dynamic>? ?? [];
    return HomeState(results: list.map((e) => ResultTest.fromJson(e)).toList());
  }
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HomeState && ListEquality().equals(other.results, results);
  }

  @override
  int get hashCode => results.hashCode;
}

// class HomeState {
//   final ResultTest? currentTest;

//   const HomeState({this.currentTest});

//   Map<String, dynamic> toMap() => {'currentTest': currentTest?.toJson()};

//   factory HomeState.fromMap(Map<String, dynamic> map) {
//     return HomeState(
//       currentTest: map['currentTest'] != null
//           ? ResultTest.fromJson(map['currentTest'])
//           : null,
//     );
//   }
// }

// class HomeState {}
// class HomeInitial extends HomeState {}
// class HomeLoading extends HomeState {}
// class HomeLoaded extends HomeState {
//   final ResultTest response;
//   HomeLoaded(this.response);
// }
// class HomeError extends HomeState {
//   final String message;
//   HomeError(this.message);
// }
