class MoviesEntity {
  int page;
  List<ResultsMovieEntity> results;
  int totalPages;
  int totalResults;

  MoviesEntity({
    this.page = 0,
    this.results = const [],
    this.totalPages = 0,
    this.totalResults = 0,
  });
}

class ResultsMovieEntity {
  bool adult;
  String backdropPath;
  List<int> genreIds;
  int id;
  String title;
  String originalLanguage;
  String originalTitle;
  String overview;
  double popularity;
  String posterPath;
  String releaseDate;
  bool softcore;
  bool video;
  double voteAverage;
  int voteCount;
  String mediaType;

  ResultsMovieEntity({
    this.adult = false,
    this.backdropPath = "",
    this.genreIds = const [],
    this.id = 0,
    this.title = "",
    this.originalLanguage = "",
    this.originalTitle = "",
    this.overview = "",
    this.popularity = 0,
    this.posterPath = "",
    this.releaseDate = "",
    this.softcore = false,
    this.video = false,
    this.voteAverage = 0,
    this.voteCount = 0,
    this.mediaType = "",
  });
}
