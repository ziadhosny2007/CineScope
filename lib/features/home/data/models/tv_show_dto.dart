import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';

class TvShowDto {
  int? page;
  List<ResultsTvShowDto>? results;
  int? totalPages;
  int? totalResults;

  TvShowDto({this.page, this.results, this.totalPages, this.totalResults});

  TvShowDto.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    results = (json['results'] as List?)
        ?.map((v) => ResultsTvShowDto.fromJson(v))
        .toList();
    totalPages = json['total_pages'];
    totalResults = json['total_results'];
  }

  TvShowEntity toEntity() {
    return TvShowEntity(
      page: page ?? 0,
      results: results?.map((e) => e.toEntity()).toList() ?? [],
      totalPages: totalPages ?? 0,
      totalResults: totalResults ?? 0,
    );
  }
}

class ResultsTvShowDto {
  bool? adult;
  String? backdropPath;
  List<int>? genreIds;
  int? id;
  List<String>? originCountry;
  String? originalLanguage;
  String? originalName;
  String? overview;
  double? popularity;
  String? posterPath;
  String? firstAirDate;
  bool? softcore;
  String? name;
  double? voteAverage;
  int? voteCount;
  String? mediaType;

  ResultsTvShowDto({
    this.adult,
    this.backdropPath,
    this.genreIds,
    this.id,
    this.originCountry,
    this.originalLanguage,
    this.originalName,
    this.overview,
    this.popularity,
    this.posterPath,
    this.firstAirDate,
    this.softcore,
    this.name,
    this.voteAverage,
    this.voteCount,
    this.mediaType,
  });

  ResultsTvShowDto.fromJson(Map<String, dynamic> json) {
    adult = json['adult'];
    backdropPath = json['backdrop_path'];
    genreIds = (json['genre_ids'] as List?)?.cast<int>();
    id = json['id'];
    originCountry = (json['origin_country'] as List?)?.cast<String>();
    originalLanguage = json['original_language'];
    originalName = json['original_name'];
    overview = json['overview'];
    popularity = (json['popularity'] as num?)?.toDouble();
    posterPath = json['poster_path'];
    firstAirDate = json['first_air_date'];
    softcore = json['softcore'];
    name = json['name'];
    voteAverage = (json['vote_average'] as num?)?.toDouble();
    voteCount = json['vote_count'];
    mediaType = json['media_type'];
  }

  ResultsTvShowEntity toEntity() {
    return ResultsTvShowEntity(
      adult: adult ?? false,
      backdropPath: backdropPath ?? "",
      genreIds: genreIds ?? const [],
      id: id ?? 0,
      originCountry: originCountry ?? const [],
      originalLanguage: originalLanguage ?? "",
      originalName: originalName ?? "",
      overview: overview ?? "",
      popularity: popularity ?? 0,
      posterPath: posterPath ?? "",
      firstAirDate: firstAirDate ?? "",
      softcore: softcore ?? false,
      name: name ?? "",
      voteAverage: voteAverage ?? 0,
      voteCount: voteCount ?? 0,
      mediaType: mediaType ?? "",
    );
  }
}
