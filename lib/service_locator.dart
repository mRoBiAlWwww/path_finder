import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:path_finder/data/repository/auth/auth_repository_impl.dart';
import 'package:path_finder/data/repository/firebase/firebase_repository_impl.dart';
import 'package:path_finder/data/repository/gemini/gemini_repository_impl.dart';
import 'package:path_finder/data/source/auth/auth_firebase_service.dart';
import 'package:path_finder/data/source/firebase/firebase_service.dart';
import 'package:path_finder/data/source/gemini/gemini_service.dart';
import 'package:path_finder/domain/repository/auth/auth.dart';
import 'package:path_finder/domain/repository/firebase/firebase.dart';
import 'package:path_finder/domain/repository/gemini/gemini.dart';
import 'package:path_finder/domain/usecase/auth/add_identity.dart';
import 'package:path_finder/domain/usecase/auth/reset_password.dart';
import 'package:path_finder/domain/usecase/auth/signin.dart';
import 'package:path_finder/domain/usecase/auth/signup.dart';
import 'package:path_finder/domain/usecase/firebase/fetch_data_firebase.dart';
import 'package:path_finder/domain/usecase/gemini/prompt_popular_career.dart';
import 'package:path_finder/domain/usecase/gemini/prompt_test.dart';
import 'package:path_finder/domain/usecase/firebase/save_result_firebase.dart';
import 'package:path_finder/presentation/auth/bloc/auth_cubit.dart';
import 'package:path_finder/presentation/career_popular/bloc/popular_career_cubit.dart';
import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
import 'package:path_finder/presentation/onboarding/bloc/onboarding_cubit.dart';
import 'package:path_finder/presentation/test/bloc/test_page_cubit.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  sl.registerSingleton<AuthFirebaseService>(AuthFirebaseServiceImpl());
  sl.registerSingleton<GeminiService>(
    GeminiServiceImpl(
      apiKey: dotenv.env['API_KEY'] ?? '',
      client: http.Client(),
    ),
  );
  sl.registerSingleton<FirebaseService>(
    FirebaseServiceImpl(FirebaseFirestore.instance),
  );

  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl());
  sl.registerSingleton<GeminiRepository>(GeminiRepositoryImpl());
  sl.registerSingleton<FirebaseRepository>(FirebaseRepositoryImpl());

  sl.registerSingleton<FetchDataUseCase>(FetchDataUseCase());
  sl.registerSingleton<SignupUseCase>(SignupUseCase());
  sl.registerSingleton<SigninUseCase>(SigninUseCase());
  sl.registerSingleton<TestUseCase>(TestUseCase());
  sl.registerSingleton<SaveResultCase>(SaveResultCase());
  sl.registerSingleton<ResetUseCase>(ResetUseCase());
  sl.registerSingleton<IdentityUseCase>(IdentityUseCase());
  sl.registerSingleton<PopularCareerUseCase>(PopularCareerUseCase());

  sl.registerSingleton<UserCubit>(UserCubit());
  sl.registerSingleton<HomeCubit>(HomeCubit());
  sl.registerSingleton<AnswerCubit>(AnswerCubit());
  sl.registerSingleton<IdentityCubit>(IdentityCubit());
  sl.registerSingleton<CareerPopularCubit>(CareerPopularCubit());
}
