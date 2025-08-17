import 'package:logback_app/utils/result.dart';

class SignUpProfileData {
  final String name;
  final String username;

  const SignUpProfileData({
    required this.name,
    required this.username
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'name': name
    };
  }
}
abstract class IProfileRepository {
  Future<Result<void>> signUpProfile(SignUpProfileData data);
}