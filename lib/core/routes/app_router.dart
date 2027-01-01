import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/features/app/view/app_section.dart';
import 'package:cinema_scope/features/auth/presentation/view/apply_action.dart';
import 'package:cinema_scope/features/auth/presentation/view/check_inbox.dart';
import 'package:cinema_scope/features/auth/presentation/view/forgot_password.dart';
import 'package:cinema_scope/features/details/presentation/view/screens/details.dart';
import 'package:cinema_scope/features/details/presentation/view/screens/person_details_view.dart';
import 'package:cinema_scope/features/home/presentation/view/screens/home.dart';
import 'package:cinema_scope/features/auth/presentation/view/login.dart';
import 'package:cinema_scope/core/screens/onboarding.dart';
import 'package:cinema_scope/features/auth/presentation/view/password_updated.dart';
import 'package:cinema_scope/features/auth/presentation/view/reset_password.dart';
import 'package:cinema_scope/features/auth/presentation/view/sign_up.dart';
import 'package:cinema_scope/core/screens/splash.dart';
import 'package:cinema_scope/features/auth/presentation/view/verify_email.dart';
import 'package:cinema_scope/features/auth/presentation/view_model/auth_cubit_cubit.dart';
import 'package:cinema_scope/features/watchList/presentation/view/screens/watch_list.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static String splash = "/splash";
  static String watchList = "/watch-list";

  static String resetPassword = "/reset-password";
  static String applyAction = "/apply-action";
  static String onboarding = "/onboarding";
  static String login = "/login";
  static String signUp = "/signUp";
  static String home = "/home";
  static String verifyEmail = "/verifyEmail";
  static String forgotPassword = "/forgotPassword";
  static String checkInbox = "/check-inbox";
  static String passwordUpdated = "/password-update";
  static String details = "/details";
  static String personDetails = "/person-details";
  static String appSection = "/app-section";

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
      GoRoute(
        path: details,
        builder: (context, state) {
          final id = state.uri.queryParameters['id'];
          final isMovie = state.uri.queryParameters['isMovie'];

          return Details(id: int.parse(id!), isMovie: bool.parse(isMovie!));
        },
      ),
      GoRoute(path: splash, builder: (context, state) => const Splash()),
      GoRoute(path: watchList, builder: (context, state) => const WatchList()),
      GoRoute(
        path: '/person/:personId',
        builder: (context, state) {
          final personId = int.parse(state.pathParameters['personId']!);

          return PersonDetailsView(personId: personId);
        },
      ),
      GoRoute(
        path: passwordUpdated,
        builder: (context, state) => const PasswordUpdated(),
      ),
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

          if (oobCode == null) return login;

          switch (mode) {
            case 'resetPassword':
              return '$resetPassword?oobCode=$oobCode';
            case 'verifyEmail':
              return '$applyAction?oobCode=$oobCode';
            default:
              return login;
          }
        },
      ),
      GoRoute(
        path: applyAction,
        builder: (context, state) =>
            ApplyAction(oobCode: state.uri.queryParameters['oobCode'] ?? ''),
      ),
      GoRoute(
        path: onboarding,
        builder: (context, state) => const Onboarding(),
      ),
      GoRoute(path: verifyEmail, builder: (context, state) => VerifyEmail()),
      GoRoute(path: home, builder: (context, state) => const Home()),
      GoRoute(
        path: appSection,
        builder: (context, state) => const AppSection(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => BlocProvider(
          create: (context) => serviceLocator<AuthCubit>(),
          child: const Login(),
        ),
      ),
      GoRoute(
        path: signUp,
        builder: (context, state) => BlocProvider(
          create: (context) => serviceLocator<AuthCubit>(),
          child: const SignUp(),
        ),
      ),
      GoRoute(
        path: forgotPassword,
        builder: (context, state) => const ForgotPassword(),
      ),
    ],
  );
}
