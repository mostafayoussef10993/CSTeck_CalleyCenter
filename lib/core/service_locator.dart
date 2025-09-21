import 'package:flutterapitest/presentation/signup/cubit/signup_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:flutterapitest/core/api_client.dart';
import 'package:flutterapitest/data/repostories/signup_repository.dart';
import 'package:flutterapitest/domain/usecases/set_user.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Repository
  sl.registerLazySingleton(() => SignUpRepository(ApiClient()));

  // UseCase
  sl.registerLazySingleton(() => SetUserUseCase());

  // Cubit
  sl.registerFactory(
    () => SignupCubit(sl<SignUpRepository>(), sl<SetUserUseCase>()),
  );
}
