import 'package:logback_app/core/use_case.dart';
import 'package:logback_app/data/repositories/profile/profile_repository.dart';
import 'package:logback_app/data/services/auth/auth_service.dart';
import 'package:logback_app/utils/result.dart';

class SignupProfileParams {
  final String email;
  final String password;
  final String name;
  final String username;

  SignupProfileParams({
    required this.email,
    required this.password,
    required this.name,
    required this.username
  });
}

class SignupProfileUseCase implements UseCase<Result<dynamic>, SignupProfileParams> {
  final IProfileRepository profileRepository;
  final IAuthService authService;
  SignupProfileUseCase({required this.profileRepository, required this.authService});

  @override
  Future<Result> call({required SignupProfileParams params}) async {
    try {
      
      await authService.signUp(email: params.email, password: params.password);
      await profileRepository.signUpProfile(SignUpProfileData(name: params.name, username: params.username));
      return const Result.ok("");
    } catch (e) {
      return Result.error(e); 
    }
  }
}