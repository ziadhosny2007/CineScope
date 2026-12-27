class MovieDetailsEntity {
  final bool adult;
  final String backdropPath;
  final MovieBelongsToCollectionEntity belongsToCollection;
  final int budget;
  final List<MovieGenreEntity> genres;
  final String homepage;
  final int id;
  final String imdbId;
  final List<String> originCountry;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String posterPath;
  final List<MovieProductionCompanyEntity> productionCompanies;
  final List<MovieProductionCountryEntity> productionCountries;
  final String releaseDate;
  final int revenue;
  final int runtime;
  final bool softcore;
  final List<MovieSpokenLanguageEntity> spokenLanguages;
  final String status;
  final String tagline;
  final String title;
  final bool video;
  final double voteAverage;
  final int voteCount;
  final MovieVideosEntity videos;
  final MovieCreditsEntity credits;
  final MovieSimilarEntity similar;

  const MovieDetailsEntity({
    required this.adult,
    required this.backdropPath,
    required this.belongsToCollection,
    required this.budget,
    required this.genres,
    required this.homepage,
    required this.id,
    required this.imdbId,
    required this.originCountry,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.productionCompanies,
    required this.productionCountries,
    required this.releaseDate,
    required this.revenue,
    required this.runtime,
    required this.softcore,
    required this.spokenLanguages,
    required this.status,
    required this.tagline,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
    required this.videos,
    required this.credits,
    required this.similar,
  });
}

class MovieBelongsToCollectionEntity {
  final int id;
  final String name;
  final String posterPath;
  final String backdropPath;

  const MovieBelongsToCollectionEntity({
    required this.id,
    required this.name,
    required this.posterPath,
    required this.backdropPath,
  });
}

class MovieGenreEntity {
  final int id;
  final String name;

  const MovieGenreEntity({
    required this.id,
    required this.name,
  });
}

class MovieProductionCompanyEntity {
  final int id;
  final String logoPath;
  final String name;
  final String originCountry;

  const MovieProductionCompanyEntity({
    required this.id,
    required this.logoPath,
    required this.name,
    required this.originCountry,
  });
}

class MovieProductionCountryEntity {
  final String iso31661;
  final String name;

  const MovieProductionCountryEntity({
    required this.iso31661,
    required this.name,
  });
}

class MovieSpokenLanguageEntity {
  final String englishName;
  final String iso6391;
  final String name;

  const MovieSpokenLanguageEntity({
    required this.englishName,
    required this.iso6391,
    required this.name,
  });
}

class MovieVideosEntity {
  final List<MovieVideoEntity> results;

  const MovieVideosEntity({
    required this.results,
  });
}

class MovieVideoEntity {
  final String iso6391;
  final String iso31661;
  final String name;
  final String key;
  final String site;
  final int size;
  final String type;
  final bool official;
  final String id;
  final String publishedAt;

  const MovieVideoEntity({
    required this.iso6391,
    required this.iso31661,
    required this.name,
    required this.key,
    required this.site,
    required this.size,
    required this.type,
    required this.official,
    required this.id,
    required this.publishedAt,
  });
}

class MovieCreditsEntity {
  final List<MovieCastEntity> cast;
  final List<MovieCrewEntity> crew;

  const MovieCreditsEntity({
    required this.cast,
    required this.crew,
  });
}

class MovieCastEntity {
  final bool adult;
  final int gender;
  final int id;
  final String knownForDepartment;
  final String name;
  final String originalName;
  final double popularity;
  final String profilePath;
  final int castId;
  final String character;
  final String creditId;
  final int order;

  const MovieCastEntity({
    required this.adult,
    required this.gender,
    required this.id,
    required this.knownForDepartment,
    required this.name,
    required this.originalName,
    required this.popularity,
    required this.profilePath,
    required this.castId,
    required this.character,
    required this.creditId,
    required this.order,
  });
}

class MovieCrewEntity {
  final bool adult;
  final int gender;
  final int id;
  final String knownForDepartment;
  final String name;
  final String originalName;
  final double popularity;
  final String profilePath;
  final String creditId;
  final String department;
  final String job;

  const MovieCrewEntity({
    required this.adult,
    required this.gender,
    required this.id,
    required this.knownForDepartment,
    required this.name,
    required this.originalName,
    required this.popularity,
    required this.profilePath,
    required this.creditId,
    required this.department,
    required this.job,
  });
}

class MovieSimilarEntity {
  final int page;
  final List<MovieSimilarResultEntity> results;
  final int totalPages;
  final int totalResults;

  const MovieSimilarEntity({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });
}

class MovieSimilarResultEntity {
  final bool adult;
  final String backdropPath;
  final List<int> genreIds;
  final int id;
  final String title;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String posterPath;
  final String releaseDate;
  final bool softcore;
  final bool video;
  final double voteAverage;
  final int voteCount;

  const MovieSimilarResultEntity({
    required this.adult,
    required this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.title,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.releaseDate,
    required this.softcore,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });
}