import 'package:flutter/material.dart';
import 'package:logback_app/core/injection.dart';
import 'package:logback_app/ui/signup/view_models/signup_view_model.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  late SignupViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = SignupViewModel(signupProfileUseCase: getIt());
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Form(
              key: viewModel.formKey,
              child: Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: viewModel.emailField,
                    decoration: const InputDecoration(label: Text("Email")),
                    validator: viewModel.validateEmail
                  ),
                  TextFormField(
                    controller: viewModel.passwordField,
                    obscureText: true,
                    decoration: const InputDecoration(label: Text("Senha")),
                    validator: viewModel.validatePassword,
                  ),
                  TextFormField(
                    controller: viewModel.nameField,
                    decoration: const InputDecoration(label: Text("Name")),
                    validator: viewModel.validateName
                  ),
                  TextFormField(
                    controller: viewModel.usernameField,
                    decoration: const InputDecoration(label: Text("Username")),
                    validator: viewModel.validateUsername
                  ),
                  ElevatedButton(onPressed: () {
                    viewModel.submitForm();
                  }, child: const Text("Sign Up")),
                  ElevatedButton(onPressed: () {
                    viewModel.getToken();
                  }, child: const Text("Print Token"))
                ],
              )),
        ),
      ),
    );
  }
}
