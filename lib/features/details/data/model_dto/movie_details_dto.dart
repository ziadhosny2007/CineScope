import 'package:cinema_scope/features/details/domain/entities/movie_details_entity.dart';

class MovieDetailsDto {
  bool? adult;
  String? backdropPath;
  MovieBelongsToCollection? belongsToCollection;
  int? budget;
  List<MovieGenres>? genres;
  String? homepage;
  int? id;
  String? imdbId;
  List<String>? originCountry;
  String? originalLanguage;
  String? originalTitle;
  String? overview;
  double? popularity;
  String? posterPath;
  List<MovieProductionCompanies>? productionCompanies;
  List<MovieProductionCountries>? productionCountries;
  String? releaseDate;
  int? revenue;
  int? runtime;
  bool? softcore;
  List<MovieSpokenLanguages>? spokenLanguages;
  String? status;
  String? tagline;
  String? title;
  bool? video;
  double? voteAverage;
  int? voteCount;
  MovieVideos? videos;
  MovieCredits? credits;
  MovieSimilar? similar;

  MovieDetailsDto({
    this.adult,
    this.backdropPath,
    this.belongsToCollection,
    this.budget,
    this.genres,
    this.homepage,
    this.id,
    this.imdbId,
    this.originCountry,
    this.originalLanguage,
    this.originalTitle,
    this.overview,
    this.popularity,
    this.posterPath,
    this.productionCompanies,
    this.productionCountries,
    this.releaseDate,
    this.revenue,
    this.runtime,
    this.softcore,
    this.spokenLanguages,
    this.status,
    this.tagline,
    this.title,
    this.video,
    this.voteAverage,
    this.voteCount,
    this.videos,
    this.credits,
    this.similar,
  });

  MovieDetailsDto.fromJson(Map<String, dynamic> json) {
    adult = json['adult'];
    backdropPath = json['backdrop_path'];
    belongsToCollection = json['belongs_to_collection'] != null ? MovieBelongsToCollection.fromJson(json['belongs_to_collection']) : null;
    budget = json['budget'];
    genres = (json['genres'] as List?)
          ?.map((v) => MovieGenres.fromJson(v))
          .toList();
    homepage = json['homepage'];
    id = json['id'];
    imdbId = json['imdb_id'];
    originCountry = (json['origin_country'] as List?)?.cast<String>();
    originalLanguage = json['original_language'];
    originalTitle = json['original_title'];
    overview = json['overview'];
    popularity = (json['popularity'] as num?)?.toDouble();
    posterPath = json['poster_path'];
    productionCompanies = (json['production_companies'] as List?)
          ?.map((v) => MovieProductionCompanies.fromJson(v))
          .toList();
    productionCountries = (json['production_countries'] as List?)
          ?.map((v) => MovieProductionCountries.fromJson(v))
          .toList();
    releaseDate = json['release_date'];
    revenue = json['revenue'];
    runtime = json['runtime'];
    softcore = json['softcore'];
    spokenLanguages = (json['spoken_languages'] as List?)
          ?.map((v) => MovieSpokenLanguages.fromJson(v))
          .toList();
    status = json['status'];
    tagline = json['tagline'];
    title = json['title'];
    video = json['video'];
    voteAverage = (json['vote_average'] as num?)?.toDouble();
    voteCount = json['vote_count'];
    videos = json['videos'] != null ? MovieVideos.fromJson(json['videos']) : null;
    credits = json['credits'] != null ? MovieCredits.fromJson(json['credits']) : null;
    similar = json['similar'] != null ? MovieSimilar.fromJson(json['similar']) : null;
  }

  MovieDetailsEntity toEntity() => MovieDetailsEntity(
        adult: adult ?? false,
        backdropPath: backdropPath ?? '',
        belongsToCollection: (belongsToCollection ?? MovieBelongsToCollection()).toEntity(),
        budget: budget ?? 0,
        genres: genres?.map((e) => e.toEntity()).toList() ?? const [],
        homepage: homepage ?? '',
        id: id ?? 0,
        imdbId: imdbId ?? '',
        originCountry: originCountry ?? const [],
        originalLanguage: originalLanguage ?? '',
        originalTitle: originalTitle ?? '',
        overview: overview ?? '',
        popularity: popularity ?? 0.0,
        posterPath: posterPath ?? '',
        productionCompanies: productionCompanies?.map((e) => e.toEntity()).toList() ?? const [],
        productionCountries: productionCountries?.map((e) => e.toEntity()).toList() ?? const [],
        releaseDate: releaseDate ?? '',
        revenue: revenue ?? 0,
        runtime: runtime ?? 0,
        softcore: softcore ?? false,
        spokenLanguages: spokenLanguages?.map((e) => e.toEntity()).toList() ?? const [],
        status: status ?? '',
        tagline: tagline ?? '',
        title: title ?? '',
        video: video ?? false,
        voteAverage: voteAverage ?? 0.0,
        voteCount: voteCount ?? 0,
        videos: (videos ?? MovieVideos()).toEntity(),
        credits: (credits ?? MovieCredits()).toEntity(),
        similar: (similar ?? MovieSimilar()).toEntity(),
      );
}

class MovieBelongsToCollection {
  int? id;
  String? name;
  String? posterPath;
  String? backdropPath;

  MovieBelongsToCollection({
    this.id,
    this.name,
    this.posterPath,
    this.backdropPath,
  });

  MovieBelongsToCollection.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    posterPath = json['poster_path'];
    backdropPath = json['backdrop_path'];
  }

  MovieBelongsToCollectionEntity toEntity() => MovieBelongsToCollectionEntity(
        id: id ?? 0,
        name: name ?? '',
        posterPath: posterPath ?? '',
        backdropPath: backdropPath ?? '',
      );
}

class MovieGenres {
  int? id;
  String? name;

  MovieGenres({
    this.id,
    this.name,
  });

  MovieGenres.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }

  MovieGenreEntity toEntity() => MovieGenreEntity(
        id: id ?? 0,
        name: name ?? '',
      );
}

class MovieProductionCompanies {
  int? id;
  String? logoPath;
  String? name;
  String? originCountry;

  MovieProductionCompanies({
    this.id,
    this.logoPath,
    this.name,
    this.originCountry,
  });

  MovieProductionCompanies.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    logoPath = json['logo_path'];
    name = json['name'];
    originCountry = json['origin_country'];
  }

  MovieProductionCompanyEntity toEntity() => MovieProductionCompanyEntity(
        id: id ?? 0,
        logoPath: logoPath ?? '',
        name: name ?? '',
        originCountry: originCountry ?? '',
      );
}

class MovieProductionCountries {
  String? iso31661;
  String? name;

  MovieProductionCountries({
    this.iso31661,
    this.name,
  });

  MovieProductionCountries.fromJson(Map<String, dynamic> json) {
    iso31661 = json['iso_3166_1'];
    name = json['name'];
  }

  MovieProductionCountryEntity toEntity() => MovieProductionCountryEntity(
        iso31661: iso31661 ?? '',
        name: name ?? '',
      );
}

class MovieSpokenLanguages {
  String? englishName;
  String? iso6391;
  String? name;

  MovieSpokenLanguages({
    this.englishName,
    this.iso6391,
    this.name,
  });

  MovieSpokenLanguages.fromJson(Map<String, dynamic> json) {
    englishName = json['english_name'];
    iso6391 = json['iso_639_1'];
    name = json['name'];
  }

  MovieSpokenLanguageEntity toEntity() => MovieSpokenLanguageEntity(
        englishName: englishName ?? '',
        iso6391: iso6391 ?? '',
        name: name ?? '',
      );
}

class MovieVideos {
  List<MovieVideoResult>? results;

  MovieVideos({
    this.results,
  });

  MovieVideos.fromJson(Map<String, dynamic> json) {
    results = (json['results'] as List?)
          ?.map((v) => MovieVideoResult.fromJson(v))
          .toList();
  }

  MovieVideosEntity toEntity() => MovieVideosEntity(
        results: results?.map((e) => e.toEntity()).toList() ?? const [],
      );
}

class MovieVideoResult {
  String? iso6391;
  String? iso31661;
  String? name;
  String? key;
  String? site;
  int? size;
  String? type;
  bool? official;
  String? id;
  String? publishedAt;

  MovieVideoResult({
    this.iso6391,
    this.iso31661,
    this.name,
    this.key,
    this.site,
    this.size,
    this.type,
    this.official,
    this.id,
    this.publishedAt,
  });

  MovieVideoResult.fromJson(Map<String, dynamic> json) {
    iso6391 = json['iso_639_1'];
    iso31661 = json['iso_3166_1'];
    name = json['name'];
    key = json['key'];
    site = json['site'];
    size = json['size'];
    type = json['type'];
    official = json['official'];
    id = json['id'];
    publishedAt = json['published_at'];
  }

  MovieVideoEntity toEntity() => MovieVideoEntity(
        iso6391: iso6391 ?? '',
        iso31661: iso31661 ?? '',
        name: name ?? '',
        key: key ?? '',
        site: site ?? '',
        size: size ?? 0,
        type: type ?? '',
        official: official ?? false,
        id: id ?? '',
        publishedAt: publishedAt ?? '',
      );
}

class MovieCredits {
  List<MovieCast>? cast;
  List<MovieCrew>? crew;

  MovieCredits({
    this.cast,
    this.crew,
  });

  MovieCredits.fromJson(Map<String, dynamic> json) {
    cast = (json['cast'] as List?)
          ?.map((v) => MovieCast.fromJson(v))
          .toList();
    crew = (json['crew'] as List?)
          ?.map((v) => MovieCrew.fromJson(v))
          .toList();
  }

  MovieCreditsEntity toEntity() => MovieCreditsEntity(
        cast: cast?.map((e) => e.toEntity()).toList() ?? const [],
        crew: crew?.map((e) => e.toEntity()).toList() ?? const [],
      );
}

class MovieCast {
  bool? adult;
  int? gender;
  int? id;
  String? knownForDepartment;
  String? name;
  String? originalName;
  double? popularity;
  String? profilePath;
  int? castId;
  String? character;
  String? creditId;
  int? order;

  MovieCast({
    this.adult,
    this.gender,
    this.id,
    this.knownForDepartment,
    this.name,
    this.originalName,
    this.popularity,
    this.profilePath,
    this.castId,
    this.character,
    this.creditId,
    this.order,
  });

  MovieCast.fromJson(Map<String, dynamic> json) {
    adult = json['adult'];
    gender = json['gender'];
    id = json['id'];
    knownForDepartment = json['known_for_department'];
    name = json['name'];
    originalName = json['original_name'];
    popularity = (json['popularity'] as num?)?.toDouble();
    profilePath = json['profile_path'];
    castId = json['cast_id'];
    character = json['character'];
    creditId = json['credit_id'];
    order = json['order'];
  }

  MovieCastEntity toEntity() => MovieCastEntity(
        adult: adult ?? false,
        gender: gender ?? 0,
        id: id ?? 0,
        knownForDepartment: knownForDepartment ?? '',
        name: name ?? '',
        originalName: originalName ?? '',
        popularity: popularity ?? 0.0,
        profilePath: profilePath ?? '',
        castId: castId ?? 0,
        character: character ?? '',
        creditId: creditId ?? '',
        order: order ?? 0,
      );
}

class MovieCrew {
  bool? adult;
  int? gender;
  int? id;
  String? knownForDepartment;
  String? name;
  String? originalName;
  double? popularity;
  String? profilePath;
  String? creditId;
  String? department;
  String? job;

  MovieCrew({
    this.adult,
    this.gender,
    this.id,
    this.knownForDepartment,
    this.name,
    this.originalName,
    this.popularity,
    this.profilePath,
    this.creditId,
    this.department,
    this.job,
  });

  MovieCrew.fromJson(Map<String, dynamic> json) {
    adult = json['adult'];
    gender = json['gender'];
    id = json['id'];
    knownForDepartment = json['known_for_department'];
    name = json['name'];
    originalName = json['original_name'];
    popularity = (json['popularity'] as num?)?.toDouble();
    profilePath = json['profile_path'];
    creditId = json['credit_id'];
    department = json['department'];
    job = json['job'];
  }

  MovieCrewEntity toEntity() => MovieCrewEntity(
        adult: adult ?? false,
        gender: gender ?? 0,
        id: id ?? 0,
        knownForDepartment: knownForDepartment ?? '',
        name: name ?? '',
        originalName: originalName ?? '',
        popularity: popularity ?? 0.0,
        profilePath: profilePath ?? '',
        creditId: creditId ?? '',
        department: department ?? '',
        job: job ?? '',
      );
}

class MovieSimilar {
  int? page;
  List<MovieSimilarResult>? results;
  int? totalPages;
  int? totalResults;

  MovieSimilar({
    this.page,
    this.results,
    this.totalPages,
    this.totalResults,
  });

  MovieSimilar.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    results = (json['results'] as List?)
          ?.map((v) => MovieSimilarResult.fromJson(v))
          .toList();
    totalPages = json['total_pages'];
    totalResults = json['total_results'];
  }

  MovieSimilarEntity toEntity() => MovieSimilarEntity(
        page: page ?? 0,
        results: results?.map((e) => e.toEntity()).toList() ?? const [],
        totalPages: totalPages ?? 0,
        totalResults: totalResults ?? 0,
      );
}

class MovieSimilarResult {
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

  MovieSimilarResult({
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
  });

  MovieSimilarResult.fromJson(Map<String, dynamic> json) {
    adult = json['adult'];
    backdropPath = json['backdrop_path'];
    genreIds = (json['genre_ids'] as List?)?.cast<int>();
    id = json['id'];
    title = json['title'];
    originalLanguage = json['original_language'];
    originalTitle = json['original_title'];
    overview = json['overview'];
    popularity = (json['popularity'] as num?)?.toDouble();
    posterPath = json['poster_path'];
    releaseDate = json['release_date'];
    softcore = json['softcore'];
    video = json['video'];
    voteAverage = (json['vote_average'] as num?)?.toDouble();
    voteCount = json['vote_count'];
  }

  MovieSimilarResultEntity toEntity() => MovieSimilarResultEntity(
        adult: adult ?? false,
        backdropPath: backdropPath ?? '',
        genreIds: genreIds ?? const [],
        id: id ?? 0,
        title: title ?? '',
        originalLanguage: originalLanguage ?? '',
        originalTitle: originalTitle ?? '',
        overview: overview ?? '',
        popularity: popularity ?? 0.0,
        posterPath: posterPath ?? '',
        releaseDate: releaseDate ?? '',
        softcore: softcore ?? false,
        video: video ?? false,
        voteAverage: voteAverage ?? 0.0,
        voteCount: voteCount ?? 0,
      );
}