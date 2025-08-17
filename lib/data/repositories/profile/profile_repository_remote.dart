import 'package:logback_app/data/repositories/profile/profile_repository.dart';
import 'package:logback_app/data/services/api/api_service.dart';
import 'package:logback_app/utils/result.dart';


class ProfileRepositoryRemote implements IProfileRepository{
  final ApiService apiService;

  ProfileRepositoryRemote({required this.apiService});

  @override
  Future<Result<dynamic>> signUpProfile(SignUpProfileData data) async {
    try {
      final result = await apiService.post('/profile/signup', body: data.toJson());
      return Result.ok(result);
    } catch (e) {
      return Result.error(e);
    }
  }
}