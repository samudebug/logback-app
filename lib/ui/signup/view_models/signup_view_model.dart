import 'dart:developer';

import 'package:flutter/widgets.dart';
import 'package:logback_app/core/injection.dart';
import 'package:logback_app/data/services/auth/auth_service.dart';
import 'package:logback_app/domain/use_cases/profile/signup_profile_use_case.dart';
import 'package:logback_app/utils/command.dart';
import 'package:logback_app/utils/result.dart';

class SignupViewModel extends ChangeNotifier {
  SignupViewModel({required this.signupProfileUseCase}) {
    signUpProfile = Command1<dynamic, SignupProfileParams>(_signUp);
  }

  final SignupProfileUseCase signupProfileUseCase;
  final IAuthService authService = getIt();

  late Command1 signUpProfile;

  final TextEditingController emailField = TextEditingController();
  final TextEditingController passwordField = TextEditingController();
  final TextEditingController nameField = TextEditingController();
  final TextEditingController usernameField = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();

  String? validateEmail(String? value) {
    if (value == null) {
      return "O Email é necessário";
    }
    if (value.isEmpty) {
      return "O Email é necessário";
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return "Insira um email válido!";
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null) {
      return "A senha é necessária";
    }
    if (value.isEmpty) {
      return "A senha é necessária";
    }
    if (value.length < 6) {
      return "A senha precisa ter no mínimo 6 caracteres";
    }
    return null;
  }

  String? validateName(String? value) {
    if (value == null) {
      return "O nome é necessário";
    }
    if (value.trim().isEmpty) {
      return "O nome é necessário";
    }

    return null;
  }

  String? validateUsername(String? value) {
    if (value == null) {
      return "O username é necessário";
    }
    if (value.trim().isEmpty) {
      return "O username é necessário";
    }
    if (value.trim().contains(" ")) {
      return "O username não pode conter espaços";
    }
    return null;
  }

  void submitForm() {
    if (formKey.currentState == null) {
      log("No form state!", name: "SignUpViewModel");
      return;
    }
    if (formKey.currentState!.validate()) {
      // Signup
      signUpProfile.execute(SignupProfileParams(
          email: emailField.text,
          password: passwordField.text,
          name: nameField.text,
          username: usernameField.text));
    }
  }

  Future<Result<dynamic>> _signUp(SignupProfileParams params) async {
    try {
      final result = await signupProfileUseCase(params: params);
      if (result is Ok) {
        log("Profile signed up sucessfully!", name: "SignUpViewModel");
      } else {
        log("Profile sign up failed!", name: "SignUpViewModel");
      }
      return const Result.ok("");
    } finally {
      notifyListeners();
    }
  }

  Future<void> getToken() async {
    final token = await this.authService.getAuthToken();
    log("Token $token");
  }
}
