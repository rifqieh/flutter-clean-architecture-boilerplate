import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../network/api_client.dart';
import '../storage/local_storage.dart';

final GetIt injector = GetIt.instance;

Future<void> configureDependencies() async {
  // Core
  injector.registerLazySingleton<Dio>(() => Dio());
  injector.registerLazySingleton<ApiClient>(() => ApiClient(injector()));

  final SharedPreferences sharedPreferences =
      await SharedPreferences.getInstance();
  injector.registerSingleton<LocalStorage>(LocalStorage(sharedPreferences));
}
