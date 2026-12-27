import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';

class MoviesDto {
  int? page;
  List<ResultsMovieDto>? results;
  int? totalPages;
  int? totalResults;

  MoviesDto({this.page, this.results, this.totalPages, this.totalResults});

  MoviesDto.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    if (json['results'] != null) {
      results = <ResultsMovieDto>[];
      json['results'].forEach((v) {
        results!.add( ResultsMovieDto.fromJson(v));
      });
    }
    totalPages = json['total_pages'];
    totalResults = json['total_results'];
  }
  MoviesEntity toEntity() {
    return MoviesEntity(
      page: page ?? 0,
      totalResults: totalResults ?? 0,
      totalPages: totalPages ?? 0,
      results: results?.map((movie) => movie.toEntity()).toList() ?? [],
    );
  }
}

class ResultsMovieDto {
  bool? adult;
  String? backdropPath;
  List<int>? genreIds;
  int? id;
  String? title;
  String? originalLanguage;
  String? originalTitle;
  String? overview;
  double? popularity;
  String? posterPath;
  String? releaseDate;
  bool? softcore;
  bool? video;
  double? voteAverage;
  int? voteCount;
  String? mediaType;

  ResultsMovieDto({
    this.adult,
    this.backdropPath,
    this.genreIds,
    this.id,
    this.title,
    this.originalLanguage,
    this.originalTitle,
    this.overview,
    this.popularity,
    this.posterPath,
    this.releaseDate,
    this.softcore,
    this.video,
    this.voteAverage,
    this.voteCount,
    this.mediaType,
  });

  ResultsMovieDto.fromJson(Map<String, dynamic> json) {
    adult = json['adult'];
    backdropPath = json['backdrop_path'];
    genreIds = json['genre_ids'].cast<int>();
    id = json['id'];
    title = json['title'];
    originalLanguage = json['original_language'];
    originalTitle = json['original_title'];
    overview = json['overview'];
    popularity = json['popularity'];
    posterPath = json['poster_path'];
    releaseDate = json['release_date'];
    softcore = json['softcore'];
    video = json['video'];
    voteAverage = json['vote_average'];
    voteCount = json['vote_count'];
    mediaType = json['media_type'];
  }
  ResultsMovieEntity toEntity() {
    return ResultsMovieEntity(
      adult: adult ?? false,
      backdropPath: backdropPath ?? "",
      genreIds: genreIds ?? [],
      id: id ?? 0,
      mediaType: mediaType ?? "",
      video: video ?? false,
      originalLanguage: originalLanguage ?? "",
      originalTitle: originalTitle ?? "",
      overview: overview ?? "",
      popularity: popularity ?? 0,
      posterPath: posterPath ?? "",
      releaseDate: releaseDate ?? "",
      softcore: softcore ?? false,
      title: title ?? "",
      voteAverage: voteAverage ?? 0,
      voteCount: voteCount ?? 0,
    );
  }
}
