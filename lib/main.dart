import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/core/routes/app_router.dart';
import 'package:cinema_scope/core/theme/app_theme.dart';
import 'package:cinema_scope/features/profile/presentation/cubit/settings_cubit.dart';
import 'package:cinema_scope/firebase_options.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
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
  runApp(
    BlocProvider(
      create: (_) => serviceLocator<SettingsCubit>()..load(),
      child: const MyApp(),
    ),
  );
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
        return BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, settings) {
            final isSystem = settings.theme == 'system';

            final selectedTheme =
                AppTheme.themes[settings.theme] ?? AppTheme.lightMode;

            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              routerConfig: AppRouter.router,

              theme: isSystem ? AppTheme.lightMode : selectedTheme,
              darkTheme: isSystem ? AppTheme.darkMode : selectedTheme,
              themeMode: isSystem ? ThemeMode.system : ThemeMode.light,

              locale: settings.locale,
              supportedLocales: S.delegate.supportedLocales,
              localizationsDelegates: const [
                S.delegate,
                ...GlobalMaterialLocalizations.delegates,
              ],
              debugShowMaterialGrid: false,
            );
          },
        );
      },
    );
  }
}