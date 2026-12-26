import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/core/routes/app_router.dart';
import 'package:cinema_scope/core/theme/app_theme.dart';
import 'package:cinema_scope/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:rive/rive.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await RiveNative.init();
  configureDependencies();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize(
    serverClientId:
        '325766156924-0fnvbfhrarnogik4qm6520ckgt33e5ru.apps.googleusercontent.com',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: AppRouter.router,
          themeMode: ThemeMode.system,
          theme: AppTheme.lightMode,
          darkTheme: AppTheme.darkMode,
          debugShowMaterialGrid: false,
        );
      },
    );
  }
}

//screen util height .h ,width .w ,fontsize .sp, padding .w ,border radius .r , 30.verticalSpace, 50% width of Screen .5.sw

// Route smoothRoute(Widget page) => PageRouteBuilder(
//   transitionDuration: const Duration(milliseconds: 300),
//   pageBuilder: (_, __, ___) => page,
//   transitionsBuilder: (_, animation, __, child) {
//     final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
//     return FadeTransition(
//       opacity: curved,
//       child: SlideTransition(
//         position: Tween(begin: const Offset(0, 0.05), end: Offset.zero).animate(curved),
//         child: child,
//       ),
//     );
//   },
// );