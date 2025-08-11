
import 'package:ai_book_app/features/auth/data/repos/auth_repos_iml.dart';
import 'package:ai_book_app/features/auth/data/source/user_datasource.dart';
import 'package:ai_book_app/features/auth/domain/repos/auth_repos.dart';
import 'package:ai_book_app/features/auth/domain/usecase/register_user.dart';
import 'package:ai_book_app/features/auth/presintitation/controllers/auht_controller.dart';
import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';

final locator = GetIt.instance;

Future<void> init() async {
  locator.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

  locator.registerLazySingleton<FirebaseAuthDataSource>(
    () => FirebaseAuthDataSourceImpl(firebaseAuth: locator()),
  );

  locator.registerLazySingleton<AuthRepos>(
    () => AuthReposIml(dataSource: locator()),
  );

  locator.registerLazySingleton<RegisterUser>(() => RegisterUser());

  locator.registerFactory<AuthController>(() => AuthController(locator()));
}