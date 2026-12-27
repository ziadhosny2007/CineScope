import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ImageConfig {
  static String base = 'https://image.tmdb.org/t/p/'; // احتياطي

  static Future<void> load(String apiKey) async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString('tmdb_config');
    final at = prefs.getInt('tmdb_config_at') ?? 0;
    if (cached != null) base = jsonDecode(cached)['images']['secure_base_url'];
    final stale =
        DateTime.now().millisecondsSinceEpoch - at > 7 * 24 * 3600 * 1000;
    if (cached == null || stale) {
      try {
        final r = await http.get(
          Uri.parse('https://api.themoviedb.org/3/configuration'),
          headers: {'Authorization': 'Bearer $apiKey'},
        );
        if (r.statusCode == 200) {
          base = jsonDecode(r.body)['images']['secure_base_url'];
          await prefs.setString('tmdb_config', r.body);
          await prefs.setInt(
            'tmdb_config_at',
            DateTime.now().millisecondsSinceEpoch,
          );
        }
      } catch (_) {}
    }
  }

  static String? url(String? path, String size) =>
      path == null ? null : '$base$size$path';
}
