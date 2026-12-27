class PersonDetailsEntity {
  final bool adult;
  final List<String> alsoKnownAs;
  final String biography;
  final String? birthday;
  final String? deathday;
  final int gender;
  final String? homepage;
  final int id;
  final String? imdbId;
  final String knownForDepartment;
  final String name;
  final String? placeOfBirth;
  final double popularity;
  final String? profilePath;

  final CombinedCreditsEntity combinedCredits;

  const PersonDetailsEntity({
    required this.adult,
    required this.alsoKnownAs,
    required this.biography,
    required this.birthday,
    required this.deathday,
    required this.gender,
    required this.homepage,
    required this.id,
    required this.imdbId,
    required this.knownForDepartment,
    required this.name,
    required this.placeOfBirth,
    required this.popularity,
    required this.profilePath,
    required this.combinedCredits,
  });
}

class CombinedCreditsEntity {
  final List<PersonCreditEntity> cast;
  final List<PersonCreditEntity> crew;

  const CombinedCreditsEntity({
    required this.cast,
    required this.crew,
  });
}

class PersonCreditEntity {
  // Common fields
  final bool adult;
  final String? backdropPath;
  final List<int> genreIds;
  final int id;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String? posterPath;
  final String releaseDate;
  final String title;
  final bool video;
  final double voteAverage;
  final int voteCount;

  // TV fields
  final String firstAirDate;
  final String name;
  final String originalName;
  final List<String> originCountry;
  final int episodeCount;

  // Credit fields
  final String character;
  final String creditId;
  final int order;
  final String mediaType;
  final String department;
  final String job;

  const PersonCreditEntity({
    required this.adult,
    required this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.releaseDate,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
    required this.firstAirDate,
    required this.name,
    required this.originalName,
    required this.originCountry,
    required this.episodeCount,
    required this.character,
    required this.creditId,
    required this.order,
    required this.mediaType,
    required this.department,
    required this.job,
  });

  String get displayTitle {
    if (mediaType == 'tv') {
      return name;
    }
    return title;
  }

  String get displayDate {
    if (mediaType == 'tv') {
      return firstAirDate;
    }
    return releaseDate;
  }
}