import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:logback_app/core/environment.dart';
import 'package:logback_app/data/repositories/profile/profile_repository.dart';
import 'package:logback_app/data/repositories/profile/profile_repository_remote.dart';
import 'package:logback_app/data/services/api/api_service.dart';
import 'package:logback_app/data/services/auth/auth_service.dart';
import 'package:logback_app/data/services/auth/auth_service_firebase.dart';
import 'package:logback_app/domain/use_cases/profile/signup_profile_use_case.dart';

final GetIt getIt = GetIt.instance;
final Dio dio = Dio(BaseOptions(baseUrl: apiUrl));

void setupServices() {
  getIt.registerSingleton<IAuthService>(AuthServiceFirebase());
  getIt.registerSingleton<ApiService>(ApiService(dio: dio, authService: getIt()));
}

void setupRepositories() {
  getIt.registerCachedFactory<IProfileRepository>(() => ProfileRepositoryRemote(apiService: getIt()));
}

void setupUseCases() {
  getIt.registerSingleton(SignupProfileUseCase(profileRepository: getIt(), authService: getIt()));
}

void setupInjection() {
  setupServices();
  setupRepositories();
  setupUseCases();
}