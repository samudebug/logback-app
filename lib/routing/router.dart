import 'package:go_router/go_router.dart';
import 'package:logback_app/routing/routes.dart';
import 'package:logback_app/ui/signup/views/signup_page.dart';

GoRouter router() => GoRouter(
  initialLocation: Routes.signup,
  debugLogDiagnostics: true,

  routes: [
    GoRoute(path: Routes.signup, builder: (context, state) => const SignupPage())
  ]
);