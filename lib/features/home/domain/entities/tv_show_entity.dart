class TvShowEntity {
  int page;
  List<ResultsTvShowEntity> results;
  int totalPages;
  int totalResults;

  TvShowEntity({
    this.page = 0,
    this.results = const [],
    this.totalPages = 0,
    this.totalResults = 0,
  });
}

class ResultsTvShowEntity {
  bool adult;
  String backdropPath;
  List<int> genreIds;
  int id;
  List<String> originCountry;
  String originalLanguage;
  String originalName;
  String overview;
  double popularity;
  String posterPath;
  String firstAirDate;
  bool softcore;
  String name;
  double voteAverage;
  int voteCount;
  String mediaType;

  ResultsTvShowEntity({
    this.adult = false,
    this.backdropPath = "",
    this.genreIds = const [],
    this.id = 0,
    this.originCountry = const [],
    this.originalLanguage = "",
    this.originalName = "",
    this.overview = "",
    this.popularity = 0,
    this.posterPath = "",
    this.firstAirDate = "",
    this.softcore = false,
    this.name = "",
    this.voteAverage = 0,
    this.voteCount = 0,
    this.mediaType = "",
  });
}
