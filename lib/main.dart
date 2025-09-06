import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_finder/core/configs/theme/app_theme.dart';
import 'package:path_finder/presentation/home_page/bloc/home_cubit.dart';
import 'package:path_finder/presentation/career_popular/bloc/popular_career_cubit.dart';
import 'package:path_finder/presentation/widget_tree/bloc/navigation_cubit.dart';
import 'package:path_finder/presentation/splash/splash.dart';
import 'package:path_finder/presentation/test/bloc/test_page_cubit.dart';
import 'package:path_finder/service_locator.dart';
import 'package:path_provider/path_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      // options: DefaultFirebaseOptions.currentPlatform,
    );
  } else {
    Firebase.app(); // ambil instance default
  }
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory((await getTemporaryDirectory()).path),
  );
  await initializeDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NavigationCubit>(create: (_) => NavigationCubit()),
        BlocProvider<HomeCubit>(create: (_) => HomeCubit()),
        BlocProvider<AnswerCubit>(create: (_) => AnswerCubit()),
        // BlocProvider<StepCubit>(create: (_) => StepCubit()),
        BlocProvider<CareerPopularCubit>(create: (_) => CareerPopularCubit()),
      ],
      child: MaterialApp(
        title: 'Path Finder',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        home: SplashPage(),
      ),
    );
  }
}
