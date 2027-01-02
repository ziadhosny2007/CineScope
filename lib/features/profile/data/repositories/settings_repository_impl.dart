import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cinema_scope/features/profile/domain/repositories/settings_repository.dart';

@LazySingleton(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._prefs);
  final SharedPreferencesAsync _prefs;

  @override
  Future<({String theme, String language})> load() async => (
        theme: await _prefs.getString('theme') ?? 'system',
        language: await _prefs.getString('language') ?? 'en',
      );

  @override
  Future<void> saveTheme(String theme) => _prefs.setString('theme', theme);

  @override
  Future<void> saveLanguage(String language) =>
      _prefs.setString('language', language);
}
