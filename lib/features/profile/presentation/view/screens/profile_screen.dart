import 'package:cinema_scope/core/di/service_locator.dart';
import 'package:cinema_scope/core/helper/context_extension.dart';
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
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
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

    final busy = context.watch<AccountCubit>().state == AccountState.loading;

    final themes = {
      ThemeMode.system: l10n.system,
      ThemeMode.light: l10n.light,
      ThemeMode.dark: l10n.dark,
    };

    final languages = {'en': l10n.english, 'ar': l10n.arabic};

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: AbsorbPointer(
          absorbing: busy,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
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

                    _tile(context, l10n.appearance, () async {
                      final value = await pickOption(
                        context,
                        themes,
                        settings.theme,
                      );

                      if (value != null && context.mounted) {
                        context.read<SettingsCubit>().setTheme(value);
                      }
                    }, value: themes[settings.theme]),

                    _tile(
                      context,
                      l10n.language,
                      () async {
                        final value = await pickOption(
                          context,
                          languages,
                          settings.locale.languageCode,
                        );

                        if (value != null && context.mounted) {
                          context.read<SettingsCubit>().setLanguage(value);
                        }
                      },
                      value: languages[settings.locale.languageCode],
                    ),

                    _tile(context, l10n.privacySecurity, () async {
                      if (user == null || user.email.isEmpty) {
                        _snack(context, l10n.guestAccount);
                      } else if (await confirm(
                        context,
                        l10n.changePassword,
                        user.email,
                      )) {
                        account.resetPassword();
                      }
                    }),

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
                        children: [Text(l10n.tmdbDisclaimer)],
                      ),
                    ),

                    _tile(context, l10n.deleteAccount, () async {
                      if (await confirm(
                        context,
                        l10n.deleteAccountQuestion,
                        l10n.deleteAccountExplanation,
                      )) {
                        account.delete();
                      }
                    }, color: Colors.redAccent),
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

                  if (await confirm(context, l10n.logOutQuestion, message)) {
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

  Future<void> _edit(BuildContext context, UserProfile? user) async {
    final l10n = S.of(context);

    final name = await askName(context, user?.name ?? '');

    if (name == null || name.isEmpty || !context.mounted) return;

    final success = await context.read<ProfileCubit>().rename(name);

    if (!success && context.mounted) {
      _snack(context, l10n.couldNotSave);
    }
  }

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
            ? Icon(Icons.person_outline, color: theme.unselectedWidgetColor)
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
      trailing: Icon(Icons.chevron_right, color: theme.unselectedWidgetColor),
    );
  }

  Widget _card(BuildContext context, Widget child) {
    final theme = context.theme;

    return Material(
      color: theme.hoverColor,
      borderRadius: BorderRadius.circular(16.r),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }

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
          Icon(Icons.chevron_right, color: theme.unselectedWidgetColor),
        ],
      ),
      onTap: onTap,
    );
  }
}
