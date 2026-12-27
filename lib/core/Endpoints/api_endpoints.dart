/// Every endpoint and base URL used by the CineScope app.
/// Paths start with "/" and are appended to the matching base URL.
/// Use the helpers at the bottom to build a full Uri.
class ApiEndpoints {
  ApiEndpoints._();

  // ---------------------------------------------------------------------------
  // Base URLs
  // ---------------------------------------------------------------------------
  static const tmdbBaseUrl = 'https://api.themoviedb.org/3';

  /// Fallback only. The real value comes from GET /configuration
  /// (images.secure_base_url) and is cached by ImageConfig.
  static const tmdbImageBaseUrl = 'https://image.tmdb.org/t/p/';

  static const kinoCheckBaseUrl = 'https://api.kinocheck.com';

  // ---------------------------------------------------------------------------
  // TMDB v3 - setup and genres
  // ---------------------------------------------------------------------------
  static const configuration = '/configuration';
  static const movieGenres = '/genre/movie/list';
  static const tvGenres = '/genre/tv/list';

  // ---------------------------------------------------------------------------
  // TMDB v3 - Home
  // ---------------------------------------------------------------------------
  static const trendingMovies = '/trending/movie/day';
  static const trendingTv = '/trending/tv/day';

  static const popularMovies = '/movie/popular';
  static const topRatedMovies = '/movie/top_rated';
  static const upcomingMovies = '/movie/upcoming';
  static const nowPlayingMovies = '/movie/now_playing';

  static const popularTv = '/tv/popular';
  static const topRatedTv = '/tv/top_rated';
  static const airingTodayTv = '/tv/airing_today';
  static const onTheAirTv = '/tv/on_the_air';
  // ---------------------------------------------------------------------------
  // TMDB v3 - Search and Filters
  // ---------------------------------------------------------------------------
  static const searchMulti = '/search/multi';
  static const discoverMovies = '/discover/movie'; // genres, year, rating, sort
  static const discoverTv = '/discover/tv';

  // ---------------------------------------------------------------------------
  // TMDB v3 - Details (need an id)
  // ---------------------------------------------------------------------------
  static String movieDetails(int movieId) => '/movie/$movieId';
  static String movieRecommendations(int movieId) =>
      '/movie/$movieId/recommendations';

  static String tvDetails(int tvId) => '/tv/$tvId';
  static String tvSeason(int tvId, int seasonNumber) =>
      '/tv/$tvId/season/$seasonNumber';
  static String tvRecommendations(int tvId) => '/tv/$tvId/recommendations';

  static String personDetails(int personId) => '/person/$personId';

  /// Values for the `append_to_response` query parameter.
  /// One request returns the details plus the extra data.
  static const movieDetailsAppend = 'credits,videos,similar';
  static const String tvDetailsAppend = 'credits,videos,similar';
  static const personDetailsAppend = 'combined_credits';

  // ---------------------------------------------------------------------------
  // KinoCheck (trailers and clips)
  // Verify the exact paths in the KinoCheck docs.
  // Query: tmdb_id, language, categories
  // ---------------------------------------------------------------------------
  static const kinoCheckMovies = '/movies';
  static const kinoCheckShows = '/shows';

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  /// Full TMDB Uri. Example:
  /// ApiEndpoints.tmdb(ApiEndpoints.trendingMovies, {'page': '1'})
  static Uri tmdb(String path, [Map<String, String>? query]) =>
      Uri.parse('$tmdbBaseUrl$path').replace(queryParameters: query);

  /// Full KinoCheck Uri.
  static Uri kinoCheck(String path, [Map<String, String>? query]) =>
      Uri.parse('$kinoCheckBaseUrl$path').replace(queryParameters: query);

  /// Image URL from a TMDB path. [base] should be the value from /configuration.
  static String? image(
    String? path,
    String size, {
    String base = tmdbImageBaseUrl,
  }) => path == null ? null : '$base$size$path';
}
