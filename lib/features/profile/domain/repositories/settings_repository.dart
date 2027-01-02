abstract interface class SettingsRepository {
  Future<({String theme, String language})> load();
  Future<void> saveTheme(String theme);
  Future<void> saveLanguage(String language);
}
