import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:cinema_scope/features/profile/domain/repositories/settings_repository.dart';

class SettingsState {
  const SettingsState({
    this.theme = ThemeMode.system,
    this.locale = const Locale('en'),
  });
  final ThemeMode theme;
  final Locale locale;
}

@injectable
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._repo) : super(const SettingsState());
  final SettingsRepository _repo;

  Future<void> load() async {
    final s = await _repo.load();
    emit(SettingsState(
      theme: ThemeMode.values.byName(s.theme),
      locale: Locale(s.language),
    ));
  }

  Future<void> setTheme(ThemeMode theme) async {
    emit(SettingsState(theme: theme, locale: state.locale));
    await _repo.saveTheme(theme.name);
  }

  Future<void> setLanguage(String code) async {
    emit(SettingsState(theme: state.theme, locale: Locale(code)));
    await _repo.saveLanguage(code);
  }
}
