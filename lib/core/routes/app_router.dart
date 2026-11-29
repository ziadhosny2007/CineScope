import 'package:cinema_scope/core/screens/check_inbox.dart';
import 'package:cinema_scope/core/screens/forgot_password.dart';
import 'package:cinema_scope/core/screens/home.dart';
import 'package:cinema_scope/core/screens/login.dart';
import 'package:cinema_scope/core/screens/onboarding.dart';
import 'package:cinema_scope/core/screens/reset_password.dart';
import 'package:cinema_scope/core/screens/sign_up.dart';
import 'package:cinema_scope/core/screens/splash.dart';
import 'package:cinema_scope/core/screens/verify_email.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static String splash = "/splash";
  static String resetPassword = "/reset-password";

  static String onboarding = "/onboarding";
  static String login = "/login";
  static String signUp = "/signUp";
  static String home = "/home";
  static String verifyEmail = "/verifyEmail";
  static String forgotPassword = "/forgotPassword";
  static String checkInbox = "/check-inbox";

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: checkInbox,
        builder: (context, state) {
          final email = state.uri.queryParameters['email'];

          return CheckInbox(email: email ?? '');
        },
      ),
      GoRoute(path: splash, builder: (context, state) => const Splash()),
      GoRoute(
        path: resetPassword,
        builder: (context, state) {
          final String? oobCode = state.uri.queryParameters['oobCode'];
          return ResetPassword(oobCode: oobCode ?? '');
        },
      ),
      GoRoute(
        path: '/__/auth/action',
        redirect: (context, state) {
          final mode = state.uri.queryParameters['mode'];
          final oobCode = state.uri.queryParameters['oobCode'];

          if (mode == 'resetPassword' && oobCode != null) {
            return '$resetPassword?oobCode=$oobCode';
          }
          return login;
        },
      ),
      GoRoute(
        path: onboarding,
        builder: (context, state) => const Onboarding(),
      ),
      GoRoute(path: verifyEmail, builder: (context, state) => VerifyEmail()),
      GoRoute(path: home, builder: (context, state) => const Home()),
      GoRoute(path: login, builder: (context, state) => const Login()),
      GoRoute(path: signUp, builder: (context, state) => const SignUp()),
      GoRoute(
        path: forgotPassword,
        builder: (context, state) => const ForgotPassword(),
      ),
    ],
  );
}
