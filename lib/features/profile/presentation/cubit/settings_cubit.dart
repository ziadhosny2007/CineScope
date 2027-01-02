import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:cinema_scope/features/profile/domain/repositories/settings_repository.dart';

class SettingsState {
  const SettingsState({
    this.theme = 'system',
    this.locale = const Locale('en'),
  });

  final String theme;
  final Locale locale;
}

@injectable
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._repo) : super(const SettingsState());

  final SettingsRepository _repo;

  Future<void> load() async {
    final settings = await _repo.load();

    emit(
      SettingsState(
        theme: settings.theme,
        locale: Locale(settings.language),
      ),
    );
  }

  Future<void> setTheme(String theme) async {
    emit(
      SettingsState(
        theme: theme,
        locale: state.locale,
      ),
    );

    await _repo.saveTheme(theme);
  }

  Future<void> setLanguage(String code) async {
    emit(
      SettingsState(
        theme: state.theme,
        locale: Locale(code),
      ),
    );

    await _repo.saveLanguage(code);
  }
}