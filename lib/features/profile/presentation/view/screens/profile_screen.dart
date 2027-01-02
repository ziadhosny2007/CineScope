
import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/core/helper/context_extension.dart';
import 'package:cinema_scope/core/theme/app_theme.dart';
import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:cinema_scope/features/profile/domain/entities/user_profile.dart';
import 'package:cinema_scope/features/profile/presentation/cubit/account_cubit.dart';
import 'package:cinema_scope/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:cinema_scope/features/profile/presentation/cubit/settings_cubit.dart';
import 'package:cinema_scope/features/profile/presentation/cubit/stats_cubit.dart';
import 'package:cinema_scope/features/profile/presentation/view/widget/profile_dialogs.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => serviceLocator<ProfileCubit>()..load()),
      BlocProvider(create: (_) => serviceLocator<StatsCubit>()..load()),
      BlocProvider(create: (_) => serviceLocator<AccountCubit>()),
    ],
    child: BlocListener<AccountCubit, AccountState>(
      listener: _onAccount,
      child: const _ProfileView(),
    ),
  );

  void _onAccount(BuildContext context, AccountState state) {
    final l10n = S.of(context);

    if (state == AccountState.signedOut) {
      context.go('/login');
      return;
    }

    final message = switch (state) {
      AccountState.needsLogin => l10n.logInAgainRetry,
      AccountState.resetSent => l10n.resetEmailSent,
      AccountState.error => l10n.somethingWentWrong,
      _ => null,
    };

    if (message != null) {
      _snack(context, message);
    }
  }
}

void _snack(BuildContext context, String message) {
  final theme = context.theme;

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message,
        style: TextStyle(color: theme.secondaryHeaderColor),
      ),
      backgroundColor: theme.disabledColor,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
    ),
  );
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final textTheme = theme.textTheme;
    final l10n = S.of(context);

    final user = context.watch<ProfileCubit>().state;
    final stats = context.watch<StatsCubit>().state;
    final settings = context.watch<SettingsCubit>().state;
    final account = context.read<AccountCubit>();

    final busy =
        context.watch<AccountCubit>().state == AccountState.loading;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: AbsorbPointer(
          absorbing: busy,
          child: ListView(
            padding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 16.h,
            ),
            children: [
              if (busy)
                LinearProgressIndicator(
                  color: theme.highlightColor,
                  backgroundColor: theme.disabledColor,
                ),

              Text(
                l10n.yourSpace,
                style: textTheme.titleMedium?.copyWith(
                  fontSize: 28.sp,
                  color: theme.hintColor,
                ),
              ),

              20.verticalSpace,

              _header(context, user),

              20.verticalSpace,

              _card(
                context,
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  child: Row(
                    children: [
                      for (final type in ListType.values)
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                '${stats[type] ?? '–'}',
                                style: textTheme.titleMedium?.copyWith(
                                  fontSize: 20.sp,
                                  color: theme.highlightColor,
                                ),
                              ),
                              4.verticalSpace,
                              Text(
                                switch (type) {
                                  ListType.toWatch => l10n.toWatch,
                                  ListType.watched => l10n.watched,
                                  ListType.favorites => l10n.favorites,
                                },
                                style: textTheme.titleSmall?.copyWith(
                                  fontSize: 11.sp,
                                  color: theme.unselectedWidgetColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              24.verticalSpace,

              Text(
                l10n.accountSection.toUpperCase(),
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                  color: theme.unselectedWidgetColor,
                ),
              ),

              10.verticalSpace,

              _card(
                context,
                Column(
                  children: [
                    _tile(
                      context,
                      l10n.editProfile,
                      () => _edit(context, user),
                    ),

                    // Theme selection
                    _tile(
                      context,
                      l10n.appearance,
                      () async {
                        final value = await _showThemePicker(
                          context,
                          settings.theme,
                        );

                        if (value != null && context.mounted) {
                          context.read<SettingsCubit>().setTheme(value);
                        }
                      },
                      value: AppTheme.themeNames[settings.theme] ??
                          l10n.system,
                    ),

                    // Language selection
                    _tile(
                      context,
                      l10n.language,
                      () async {
                        final value = await _showLanguagePicker(
                          context,
                          settings.locale.languageCode,
                        );

                        if (value != null && context.mounted) {
                          context.read<SettingsCubit>().setLanguage(value);
                        }
                      },
                      value: settings.locale.languageCode == 'ar'
                          ? l10n.arabic
                          : l10n.english,
                    ),

                    _tile(
                      context,
                      l10n.privacySecurity,
                      () async {
                        if (user == null || user.email.isEmpty) {
                          _snack(context, l10n.guestAccount);
                        } else if (await confirm(
                          context,
                          l10n.changePassword,
                          user.email,
                        )) {
                          account.resetPassword();
                        }
                      },
                    ),

                    _tile(
                      context,
                      l10n.aboutCredits,
                      () => showAboutDialog(
                        context: context,
                        applicationName: 'Cinema Scope',
                        applicationVersion: '1.0.0',
                        applicationIcon: Icon(
                          Icons.movie_creation_outlined,
                          color: theme.highlightColor,
                          size: 32.sp,
                        ),
                        children: [
                          Text(l10n.tmdbDisclaimer),
                        ],
                      ),
                    ),

                    _tile(
                      context,
                      l10n.deleteAccount,
                      () async {
                        if (await confirm(
                          context,
                          l10n.deleteAccountQuestion,
                          l10n.deleteAccountExplanation,
                        )) {
                          account.delete();
                        }
                      },
                      color: Colors.redAccent,
                    ),
                  ],
                ),
              ),

              12.verticalSpace,

              TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                  alignment: AlignmentDirectional.centerStart,
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 12.h,
                  ),
                ),
                icon: const Icon(Icons.logout),
                label: Text(l10n.logOut),
                onPressed: () async {
                  final message = user == null || user.email.isEmpty
                      ? l10n.guestLosesLists
                      : user.email;

                  if (await confirm(
                    context,
                    l10n.logOutQuestion,
                    message,
                  )) {
                    account.signOut();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // Theme picker
  // ---------------------------------------------------------

  Future<String?> _showThemePicker(
    BuildContext context,
    String selectedTheme,
  ) {
    final theme = context.theme;
    final l10n = S.of(context);

    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: theme.cardColor,
      isScrollControlled: true,
      useSafeArea: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24.r),
        ),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20.w,
            12.h,
            20.w,
            24.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _sheetHandle(theme),

              20.verticalSpace,

              _sheetTitle(
                theme,
                Icons.palette_outlined,
                l10n.appearance,
              ),

              18.verticalSpace,

              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _themeOption(
                        context: sheetContext,
                        name: l10n.system,
                        themeData: AppTheme.lightMode,
                        selected: selectedTheme == 'system',
                        system: true,
                        onTap: () {
                          Navigator.pop(sheetContext, 'system');
                        },
                      ),

                      ...AppTheme.themes.entries.map((entry) {
                        return _themeOption(
                          context: sheetContext,
                          name: AppTheme.themeNames[entry.key] ??
                              entry.key,
                          themeData: entry.value,
                          selected: selectedTheme == entry.key,
                          onTap: () {
                            Navigator.pop(sheetContext, entry.key);
                          },
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _themeOption({
    required BuildContext context,
    required String name,
    required ThemeData themeData,
    required bool selected,
    required VoidCallback onTap,
    bool system = false,
  }) {
    final currentTheme = context.theme;

    final primary = themeData.colorScheme.primary;
    final background = themeData.scaffoldBackgroundColor;
    final surface = themeData.cardColor;
    final secondary = themeData.colorScheme.secondary;

    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: selected
                ? currentTheme.highlightColor.withValues(alpha: 0.08)
                : currentTheme.scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: selected
                  ? currentTheme.highlightColor
                  : currentTheme.disabledColor.withValues(alpha: 0.25),
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              // Color preview
              Container(
                width: 76.w,
                height: 54.h,
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(9.r),
                  border: Border.all(
                    color: Colors.grey.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 17.w,
                      decoration: BoxDecoration(
                        color: primary,
                        borderRadius: BorderRadius.circular(5.r),
                      ),
                    ),
                    5.horizontalSpace,
                    Expanded(
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: surface,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                            ),
                          ),
                          4.verticalSpace,
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 8.h,
                                  decoration: BoxDecoration(
                                    color: secondary,
                                    borderRadius: BorderRadius.circular(3.r),
                                  ),
                                ),
                              ),
                              3.horizontalSpace,
                              Expanded(
                                child: Container(
                                  height: 8.h,
                                  decoration: BoxDecoration(
                                    color: primary,
                                    borderRadius: BorderRadius.circular(3.r),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              14.horizontalSpace,

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: currentTheme.textTheme.titleSmall?.copyWith(
                        color: currentTheme.hintColor,
                        fontWeight: selected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    if (system) ...[
                      3.verticalSpace,
                      Text(
                        'Follow device settings',
                        style: currentTheme.textTheme.bodySmall?.copyWith(
                          color: currentTheme.unselectedWidgetColor,
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              if (selected)
                Icon(
                  Icons.check_circle_rounded,
                  color: currentTheme.highlightColor,
                  size: 21.sp,
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------
  // Language picker
  // ---------------------------------------------------------

  Future<String?> _showLanguagePicker(
    BuildContext context,
    String selectedLanguage,
  ) {
    final theme = context.theme;
    final l10n = S.of(context);

    final languages = [
      {
        'code': 'en',
        'name': l10n.english,
        'subtitle': 'English',
        'symbol': 'EN',
      },
      {
        'code': 'ar',
        'name': l10n.arabic,
        'subtitle': 'العربية',
        'symbol': 'AR',
      },
    ];

    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: theme.cardColor,
      useSafeArea: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24.r),
        ),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20.w,
            12.h,
            20.w,
            24.h,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _sheetHandle(theme),

              20.verticalSpace,

              _sheetTitle(
                theme,
                Icons.language_rounded,
                l10n.language,
              ),

              18.verticalSpace,

              ...languages.map((language) {
                final selected =
                    selectedLanguage == language['code'];

                return Padding(
                  padding: EdgeInsets.only(bottom: 10.h),
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(
                        sheetContext,
                        language['code'],
                      );
                    },
                    borderRadius: BorderRadius.circular(14.r),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: EdgeInsets.all(14.w),
                      decoration: BoxDecoration(
                        color: selected
                            ? theme.highlightColor.withValues(alpha: 0.08)
                            : theme.scaffoldBackgroundColor,
                        borderRadius: BorderRadius.circular(14.r),
                        border: Border.all(
                          color: selected
                              ? theme.highlightColor
                              : theme.disabledColor.withValues(alpha: 0.25),
                          width: selected ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 46.w,
                            height: 46.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: theme.highlightColor.withValues(
                                alpha: 0.12,
                              ),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Text(
                              language['symbol']!,
                              style: TextStyle(
                                color: theme.highlightColor,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          14.horizontalSpace,

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  language['name']!,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    color: theme.hintColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                3.verticalSpace,
                                Text(
                                  language['subtitle']!,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.unselectedWidgetColor,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          if (selected)
                            Icon(
                              Icons.check_circle_rounded,
                              color: theme.highlightColor,
                              size: 21.sp,
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------
  // Shared bottom sheet widgets
  // ---------------------------------------------------------

  Widget _sheetHandle(ThemeData theme) {
    return Container(
      width: 38.w,
      height: 4.h,
      decoration: BoxDecoration(
        color: theme.disabledColor,
        borderRadius: BorderRadius.circular(10.r),
      ),
    );
  }

  Widget _sheetTitle(
    ThemeData theme,
    IconData icon,
    String title,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          color: theme.highlightColor,
          size: 22.sp,
        ),
        10.horizontalSpace,
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: theme.hintColor,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------
  // Edit profile
  // ---------------------------------------------------------

  Future<void> _edit(BuildContext context, UserProfile? user) async {
    final l10n = S.of(context);

    final name = await askName(
      context,
      user?.name ?? '',
    );

    if (name == null || name.isEmpty || !context.mounted) return;

    final success = await context.read<ProfileCubit>().rename(name);

    if (!success && context.mounted) {
      _snack(context, l10n.couldNotSave);
    }
  }

  // ---------------------------------------------------------
  // Profile header
  // ---------------------------------------------------------

  Widget _header(BuildContext context, UserProfile? user) {
    final theme = context.theme;
    final l10n = S.of(context);
    final photo = user?.photoUrl;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: () => _edit(context, user),
      leading: CircleAvatar(
        radius: 28.r,
        backgroundColor: theme.disabledColor,
        backgroundImage: photo == null ? null : NetworkImage(photo),
        child: photo == null
            ? Icon(
                Icons.person_outline,
                color: theme.unselectedWidgetColor,
              )
            : null,
      ),
      title: Text(
        user == null || user.name.isEmpty ? l10n.guest : user.name,
        style: theme.textTheme.titleMedium?.copyWith(
          fontSize: 16.sp,
          color: theme.hintColor,
        ),
      ),
      subtitle: Text(
        user?.email ?? '',
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.unselectedWidgetColor,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: theme.unselectedWidgetColor,
      ),
    );
  }

  // ---------------------------------------------------------
  // Card
  // ---------------------------------------------------------

  Widget _card(BuildContext context, Widget child) {
    final theme = context.theme;

    return Material(
      color: theme.hoverColor,
      borderRadius: BorderRadius.circular(16.r),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }

  // ---------------------------------------------------------
  // Profile tile
  // ---------------------------------------------------------

  Widget _tile(
    BuildContext context,
    String title,
    VoidCallback onTap, {
    String? value,
    Color? color,
  }) {
    final theme = context.theme;

    return ListTile(
      title: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          fontSize: 14.sp,
          color: color ?? theme.hintColor,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null)
            Text(
              value,
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.unselectedWidgetColor,
              ),
            ),
          6.horizontalSpace,
          Icon(
            Icons.chevron_right,
            color: theme.unselectedWidgetColor,
          ),
        ],
      ),
      onTap: onTap,
    );
  }
}
