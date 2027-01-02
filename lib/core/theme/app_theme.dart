import 'package:cinema_scope/core/theme/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  static final Map<String, ThemeData> themes = {
  'light': lightMode,
  'dark': darkMode,
  'midnight': midnightMode,
  'emerald': emeraldMode,
  'royal': royalMode,
  'sunset': sunsetMode,
  'ocean': oceanMode,
  'rose': roseMode,
  'crimson': crimsonMode,
  'arctic': arcticMode,
  'signature': signatureMode,
  'blush': blushMode,
};

static const Map<String, String> themeNames = {
  'system': 'System Default',
  'light': 'Light',
  'dark': 'Dark',
  'midnight': 'Midnight',
  'emerald': 'Emerald',
  'royal': 'Royal',
  'sunset': 'Sunset',
  'ocean': 'Ocean',
  'rose': 'Rose',
  'crimson': 'Crimson',
  'arctic': 'Arctic',
  'signature': 'Signature',
  'blush': 'Blush',
};
  static ThemeData darkMode = ThemeData(
    scaffoldBackgroundColor: AppColor.backgroundDark,
    hoverColor: AppColor.surfaceDark,
    highlightColor: AppColor.accentDark,
    focusColor: AppColor.borderDark,
    hintColor: AppColor.textDark,
    secondaryHeaderColor: AppColor.onAccentDark,
    canvasColor: AppColor.accentSoftDark,
    indicatorColor: AppColor.successDark,
    disabledColor: AppColor.raisedDark,
    unselectedWidgetColor: AppColor.mutedDark,
    textTheme: TextTheme(
      titleMedium: TextStyle(
        fontWeight: .bold,
        fontSize: 22.sp,
        color: AppColor.textDark,
      ),
      titleSmall: TextStyle(fontSize: 15.sp, color: AppColor.mutedDark),
    ),
  );
  static ThemeData lightMode = ThemeData(
    scaffoldBackgroundColor: AppColor.backgroundLight,
    focusColor: AppColor.borderLight,
    hoverColor: AppColor.surfaceLight,
    secondaryHeaderColor: AppColor.onAccentLight,
    canvasColor: AppColor.accentSoftLight,
    unselectedWidgetColor: AppColor.mutedLight,
    indicatorColor: AppColor.successLight,
    disabledColor: AppColor.raisedLight,
    highlightColor: AppColor.accentLight,
    hintColor: AppColor.textLight,
    textTheme: TextTheme(
      titleMedium: TextStyle(
        fontWeight: .bold,
        fontSize: 22.sp,
        color: AppColor.textLight,
      ),
      titleSmall: TextStyle(fontSize: 15.sp, color: AppColor.mutedLight),
    ),
  );

  static ThemeData midnightMode = ThemeData(
    brightness: Brightness.dark,

    colorScheme: ColorScheme.dark(
      primary: AppColor.accentMidnight,
      onPrimary: AppColor.onAccentMidnight,
      secondary: AppColor.accentSoftMidnight,
      surface: AppColor.surfaceMidnight,
      onSurface: AppColor.textMidnight,
      error: AppColor.dangerMidnight,
      outline: AppColor.borderMidnight,
    ),

    scaffoldBackgroundColor: AppColor.backgroundMidnight,
    hoverColor: AppColor.surfaceMidnight,
    highlightColor: AppColor.accentMidnight,
    focusColor: AppColor.borderMidnight,
    hintColor: AppColor.textMidnight,
    secondaryHeaderColor: AppColor.onAccentMidnight,
    canvasColor: AppColor.accentSoftMidnight,
    indicatorColor: AppColor.successMidnight,
    disabledColor: AppColor.raisedMidnight,
    unselectedWidgetColor: AppColor.mutedMidnight,

    textTheme: TextTheme(
      titleMedium: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 22.sp,
        color: AppColor.textMidnight,
      ),
      titleSmall: TextStyle(fontSize: 15.sp, color: AppColor.mutedMidnight),
    ),
  );

  static ThemeData emeraldMode = ThemeData(
    brightness: Brightness.dark,

    colorScheme: ColorScheme.dark(
      primary: AppColor.accentEmerald,
      onPrimary: AppColor.onAccentEmerald,
      secondary: AppColor.accentSoftEmerald,
      surface: AppColor.surfaceEmerald,
      onSurface: AppColor.textEmerald,
      error: AppColor.dangerEmerald,
      outline: AppColor.borderEmerald,
    ),

    scaffoldBackgroundColor: AppColor.backgroundEmerald,
    hoverColor: AppColor.surfaceEmerald,
    highlightColor: AppColor.accentEmerald,
    focusColor: AppColor.borderEmerald,
    hintColor: AppColor.textEmerald,
    secondaryHeaderColor: AppColor.onAccentEmerald,
    canvasColor: AppColor.accentSoftEmerald,
    indicatorColor: AppColor.successEmerald,
    disabledColor: AppColor.raisedEmerald,
    unselectedWidgetColor: AppColor.mutedEmerald,

    textTheme: TextTheme(
      titleMedium: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 22.sp,
        color: AppColor.textEmerald,
      ),
      titleSmall: TextStyle(fontSize: 15.sp, color: AppColor.mutedEmerald),
    ),
  );
  static ThemeData royalMode = ThemeData(
  brightness: Brightness.dark,

  colorScheme: ColorScheme.dark(
    primary: AppColor.accentRoyal,
    onPrimary: AppColor.onAccentRoyal,
    secondary: AppColor.accentSoftRoyal,
    surface: AppColor.surfaceRoyal,
    onSurface: AppColor.textRoyal,
    error: AppColor.dangerRoyal,
    outline: AppColor.borderRoyal,
  ),

  scaffoldBackgroundColor: AppColor.backgroundRoyal,
  hoverColor: AppColor.surfaceRoyal,
  highlightColor: AppColor.accentRoyal,
  focusColor: AppColor.borderRoyal,
  hintColor: AppColor.textRoyal,
  secondaryHeaderColor: AppColor.onAccentRoyal,
  canvasColor: AppColor.accentSoftRoyal,
  indicatorColor: AppColor.successRoyal,
  disabledColor: AppColor.raisedRoyal,
  unselectedWidgetColor: AppColor.mutedRoyal,

  textTheme: TextTheme(
    titleMedium: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22.sp,
      color: AppColor.textRoyal,
    ),
    titleSmall: TextStyle(
      fontSize: 15.sp,
      color: AppColor.mutedRoyal,
    ),
  ),
);
static ThemeData sunsetMode = ThemeData(
  brightness: Brightness.dark,

  colorScheme: ColorScheme.dark(
    primary: AppColor.accentSunset,
    onPrimary: AppColor.onAccentSunset,
    secondary: AppColor.accentSoftSunset,
    surface: AppColor.surfaceSunset,
    onSurface: AppColor.textSunset,
    error: AppColor.dangerSunset,
    outline: AppColor.borderSunset,
  ),

  scaffoldBackgroundColor: AppColor.backgroundSunset,
  hoverColor: AppColor.surfaceSunset,
  highlightColor: AppColor.accentSunset,
  focusColor: AppColor.borderSunset,
  hintColor: AppColor.textSunset,
  secondaryHeaderColor: AppColor.onAccentSunset,
  canvasColor: AppColor.accentSoftSunset,
  indicatorColor: AppColor.successSunset,
  disabledColor: AppColor.raisedSunset,
  unselectedWidgetColor: AppColor.mutedSunset,

  textTheme: TextTheme(
    titleMedium: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22.sp,
      color: AppColor.textSunset,
    ),
    titleSmall: TextStyle(
      fontSize: 15.sp,
      color: AppColor.mutedSunset,
    ),
  ),
);

static ThemeData oceanMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    primary: AppColor.accentOcean,
    onPrimary: AppColor.onAccentOcean,
    secondary: AppColor.accentSoftOcean,
    surface: AppColor.surfaceOcean,
    onSurface: AppColor.textOcean,
    error: AppColor.dangerOcean,
    outline: AppColor.borderOcean,
  ),
  scaffoldBackgroundColor: AppColor.backgroundOcean,
  hoverColor: AppColor.surfaceOcean,
  highlightColor: AppColor.accentOcean,
  focusColor: AppColor.borderOcean,
  hintColor: AppColor.textOcean,
  secondaryHeaderColor: AppColor.onAccentOcean,
  canvasColor: AppColor.accentSoftOcean,
  indicatorColor: AppColor.successOcean,
  disabledColor: AppColor.raisedOcean,
  unselectedWidgetColor: AppColor.mutedOcean,
  textTheme: TextTheme(
    titleMedium: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22.sp,
      color: AppColor.textOcean,
    ),
    titleSmall: TextStyle(
      fontSize: 15.sp,
      color: AppColor.mutedOcean,
    ),
  ),
);

static ThemeData roseMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    primary: AppColor.accentRose,
    onPrimary: AppColor.onAccentRose,
    secondary: AppColor.accentSoftRose,
    surface: AppColor.surfaceRose,
    onSurface: AppColor.textRose,
    error: AppColor.dangerRose,
    outline: AppColor.borderRose,
  ),
  scaffoldBackgroundColor: AppColor.backgroundRose,
  hoverColor: AppColor.surfaceRose,
  highlightColor: AppColor.accentRose,
  focusColor: AppColor.borderRose,
  hintColor: AppColor.textRose,
  secondaryHeaderColor: AppColor.onAccentRose,
  canvasColor: AppColor.accentSoftRose,
  indicatorColor: AppColor.successRose,
  disabledColor: AppColor.raisedRose,
  unselectedWidgetColor: AppColor.mutedRose,
  textTheme: TextTheme(
    titleMedium: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22.sp,
      color: AppColor.textRose,
    ),
    titleSmall: TextStyle(
      fontSize: 15.sp,
      color: AppColor.mutedRose,
    ),
  ),
);
static ThemeData crimsonMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    primary: AppColor.accentCrimson,
    onPrimary: AppColor.onAccentCrimson,
    secondary: AppColor.accentSoftCrimson,
    surface: AppColor.surfaceCrimson,
    onSurface: AppColor.textCrimson,
    error: AppColor.dangerCrimson,
    outline: AppColor.borderCrimson,
  ),
  scaffoldBackgroundColor: AppColor.backgroundCrimson,
  hoverColor: AppColor.surfaceCrimson,
  highlightColor: AppColor.accentCrimson,
  focusColor: AppColor.borderCrimson,
  hintColor: AppColor.textCrimson,
  secondaryHeaderColor: AppColor.onAccentCrimson,
  canvasColor: AppColor.accentSoftCrimson,
  indicatorColor: AppColor.successCrimson,
  disabledColor: AppColor.raisedCrimson,
  unselectedWidgetColor: AppColor.mutedCrimson,
  textTheme: TextTheme(
    titleMedium: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22.sp,
      color: AppColor.textCrimson,
    ),
    titleSmall: TextStyle(
      fontSize: 15.sp,
      color: AppColor.mutedCrimson,
    ),
  ),
);

static ThemeData arcticMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    primary: AppColor.accentArctic,
    onPrimary: AppColor.onAccentArctic,
    secondary: AppColor.accentSoftArctic,
    surface: AppColor.surfaceArctic,
    onSurface: AppColor.textArctic,
    error: AppColor.dangerArctic,
    outline: AppColor.borderArctic,
  ),
  scaffoldBackgroundColor: AppColor.backgroundArctic,
  hoverColor: AppColor.surfaceArctic,
  highlightColor: AppColor.accentArctic,
  focusColor: AppColor.borderArctic,
  hintColor: AppColor.textArctic,
  secondaryHeaderColor: AppColor.onAccentArctic,
  canvasColor: AppColor.accentSoftArctic,
  indicatorColor: AppColor.successArctic,
  disabledColor: AppColor.raisedArctic,
  unselectedWidgetColor: AppColor.mutedArctic,
  textTheme: TextTheme(
    titleMedium: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22.sp,
      color: AppColor.textArctic,
    ),
    titleSmall: TextStyle(
      fontSize: 15.sp,
      color: AppColor.mutedArctic,
    ),
  ),
);


static ThemeData signatureMode = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,

  colorScheme: ColorScheme.dark(
    primary: AppColor.accentSignature,
    onPrimary: AppColor.onAccentSignature,

    secondary: AppColor.mutedSignature,
    onSecondary: AppColor.onAccentSignature,

    surface: AppColor.surfaceSignature,
    onSurface: AppColor.textSignature,

    error: AppColor.dangerSignature,
    onError: AppColor.onAccentSignature,

    outline: AppColor.borderSignature,
    surfaceContainerHighest: AppColor.raisedSignature,
  ),

  scaffoldBackgroundColor: AppColor.backgroundSignature,

  hoverColor: AppColor.surfaceSignature,
  highlightColor: AppColor.accentSignature,
  focusColor: AppColor.borderSignature,
  hintColor: AppColor.mutedSignature,

  secondaryHeaderColor: AppColor.onAccentSignature,
  canvasColor: AppColor.accentSoftSignature,

  indicatorColor: AppColor.accentSignature,
  disabledColor: AppColor.raisedSignature,
  unselectedWidgetColor: AppColor.mutedSignature,

  textTheme: TextTheme(
    titleLarge: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 26.sp,
      color: AppColor.textSignature,
    ),

    titleMedium: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22.sp,
      color: AppColor.textSignature,
    ),

    titleSmall: TextStyle(
      fontSize: 15.sp,
      color: AppColor.mutedSignature,
    ),

    bodyLarge: TextStyle(
      fontSize: 16.sp,
      color: AppColor.textSignature,
    ),

    bodyMedium: TextStyle(
      fontSize: 14.sp,
      color: AppColor.mutedSignature,
    ),

    labelLarge: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 14.sp,
      color: AppColor.accentSignature,
    ),
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: AppColor.backgroundSignature,
    foregroundColor: AppColor.textSignature,
    elevation: 0,
    centerTitle: false,
  ),

  dividerTheme: DividerThemeData(
    color: AppColor.borderSignature,
    thickness: 0.8,
  ),

  cardTheme: CardThemeData(
    color: AppColor.surfaceSignature,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16.r),
      side: BorderSide(
        color: AppColor.borderSignature,
      ),
    ),
  ),
);


static ThemeData blushMode = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,

  colorScheme: ColorScheme.light(
    primary: AppColor.accentBlush,
    onPrimary: AppColor.onAccentBlush,
    secondary: AppColor.accentSoftBlush,
    onSecondary: AppColor.textBlush,
    surface: AppColor.surfaceBlush,
    onSurface: AppColor.textBlush,
    error: AppColor.dangerBlush,
    onError: AppColor.onAccentBlush,
    outline: AppColor.borderBlush,
    surfaceContainerHighest: AppColor.raisedBlush,
  ),

  scaffoldBackgroundColor: AppColor.backgroundBlush,

  hoverColor: AppColor.raisedBlush,
  highlightColor: AppColor.accentBlush,
  focusColor: AppColor.borderBlush,
  hintColor: AppColor.mutedBlush,

  secondaryHeaderColor: AppColor.onAccentBlush,
  canvasColor: AppColor.accentSoftBlush,

  indicatorColor: AppColor.successBlush,
  disabledColor: AppColor.raisedBlush,
  unselectedWidgetColor: AppColor.mutedBlush,

  textTheme: TextTheme(
    titleLarge: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 26.sp,
      color: AppColor.textBlush,
    ),
    titleMedium: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 22.sp,
      color: AppColor.textBlush,
    ),
    titleSmall: TextStyle(
      fontSize: 15.sp,
      color: AppColor.mutedBlush,
    ),
    bodyLarge: TextStyle(
      fontSize: 16.sp,
      color: AppColor.textBlush,
    ),
    bodyMedium: TextStyle(
      fontSize: 14.sp,
      color: AppColor.mutedBlush,
    ),
    labelLarge: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 14.sp,
      color: AppColor.accentBlush,
    ),
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: AppColor.backgroundBlush,
    foregroundColor: AppColor.textBlush,
    elevation: 0,
    centerTitle: false,
  ),

  cardTheme: CardThemeData(
    color: AppColor.surfaceBlush,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16.r),
      side: BorderSide(color: AppColor.borderBlush),
    ),
  ),

  dividerTheme: DividerThemeData(
    color: AppColor.borderBlush,
    thickness: 0.8,
  ),
);


}
