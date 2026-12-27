import '../../domain/entities/person_details_entity.dart';

class PersonDetailsDto {
  final bool? adult;
  final List<String>? alsoKnownAs;
  final String? biography;
  final String? birthday;
  final String? deathday;
  final int? gender;
  final String? homepage;
  final int? id;
  final String? imdbId;
  final String? knownForDepartment;
  final String? name;
  final String? placeOfBirth;
  final double? popularity;
  final String? profilePath;

  final CombinedCreditsDto? combinedCredits;

  const PersonDetailsDto({
    this.adult,
    this.alsoKnownAs,
    this.biography,
    this.birthday,
    this.deathday,
    this.gender,
    this.homepage,
    this.id,
    this.imdbId,
    this.knownForDepartment,
    this.name,
    this.placeOfBirth,
    this.popularity,
    this.profilePath,
    this.combinedCredits,
  });

  factory PersonDetailsDto.fromJson(Map<String, dynamic> json) {
    return PersonDetailsDto(
      adult: json['adult'] as bool?,
      alsoKnownAs: (json['also_known_as'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      biography: json['biography'] as String?,
      birthday: json['birthday'] as String?,
      deathday: json['deathday'] as String?,
      gender: json['gender'] as int?,
      homepage: json['homepage'] as String?,
      id: json['id'] as int?,
      imdbId: json['imdb_id'] as String?,
      knownForDepartment: json['known_for_department'] as String?,
      name: json['name'] as String?,
      placeOfBirth: json['place_of_birth'] as String?,
      popularity: (json['popularity'] as num?)?.toDouble(),
      profilePath: json['profile_path'] as String?,
      combinedCredits: json['combined_credits'] == null
          ? null
          : CombinedCreditsDto.fromJson(
              json['combined_credits'] as Map<String, dynamic>,
            ),
    );
  }

  PersonDetailsEntity toEntity() {
    return PersonDetailsEntity(
      adult: adult ?? false,
      alsoKnownAs: alsoKnownAs ?? [],
      biography: biography ?? '',
      birthday: birthday,
      deathday: deathday,
      gender: gender ?? 0,
      homepage: homepage,
      id: id ?? 0,
      imdbId: imdbId,
      knownForDepartment: knownForDepartment ?? '',
      name: name ?? 'Unknown',
      placeOfBirth: placeOfBirth,
      popularity: popularity ?? 0.0,
      profilePath: profilePath,
      combinedCredits:
          combinedCredits?.toEntity() ??
          const CombinedCreditsEntity(cast: [], crew: []),
    );
  }
}

class CombinedCreditsDto {
  final List<PersonCreditDto>? cast;
  final List<PersonCreditDto>? crew;

  const CombinedCreditsDto({this.cast, this.crew});

  factory CombinedCreditsDto.fromJson(Map<String, dynamic> json) {
    return CombinedCreditsDto(
      cast: (json['cast'] as List<dynamic>?)
          ?.whereType<Map<String, dynamic>>()
          .map(PersonCreditDto.fromJson)
          .toList(),
      crew: (json['crew'] as List<dynamic>?)
          ?.whereType<Map<String, dynamic>>()
          .map(PersonCreditDto.fromJson)
          .toList(),
    );
  }

  CombinedCreditsEntity toEntity() {
    return CombinedCreditsEntity(
      cast: cast?.map((e) => e.toEntity()).toList() ?? [],
      crew: crew?.map((e) => e.toEntity()).toList() ?? [],
    );
  }
}

class PersonCreditDto {
  // Common fields
  final bool? adult;
  final String? backdropPath;
  final List<int>? genreIds;
  final int? id;
  final String? originalLanguage;
  final String? originalTitle;
  final String? overview;
  final double? popularity;
  final String? posterPath;
  final String? releaseDate;
  final String? title;
  final bool? video;
  final double? voteAverage;
  final int? voteCount;

  // TV fields
  final String? firstAirDate;
  final String? name;
  final String? originalName;
  final List<String>? originCountry;
  final int? episodeCount;

  // Credit fields
  final String? character;
  final String? creditId;
  final int? order;
  final String? mediaType;
  final String? department;
  final String? job;

  const PersonCreditDto({
    this.adult,
    this.backdropPath,
    this.genreIds,
    this.id,
    this.originalLanguage,
    this.originalTitle,
    this.overview,
    this.popularity,
    this.posterPath,
    this.releaseDate,
    this.title,
    this.video,
    this.voteAverage,
    this.voteCount,
    this.firstAirDate,
    this.name,
    this.originalName,
    this.originCountry,
    this.episodeCount,
    this.character,
    this.creditId,
    this.order,
    this.mediaType,
    this.department,
    this.job,
  });

  factory PersonCreditDto.fromJson(Map<String, dynamic> json) {
    return PersonCreditDto(
      adult: json['adult'] as bool?,
      backdropPath: json['backdrop_path'] as String?,
      genreIds: (json['genre_ids'] as List<dynamic>?)
          ?.map((e) => e as int)
          .toList(),
      id: json['id'] as int?,
      originalLanguage: json['original_language'] as String?,
      originalTitle: json['original_title'] as String?,
      overview: json['overview'] as String?,
      popularity: (json['popularity'] as num?)?.toDouble(),
      posterPath: json['poster_path'] as String?,
      releaseDate: json['release_date'] as String?,
      title: json['title'] as String?,
      video: json['video'] as bool?,
      voteAverage: (json['vote_average'] as num?)?.toDouble(),
      voteCount: json['vote_count'] as int?,
      firstAirDate: json['first_air_date'] as String?,
      name: json['name'] as String?,
      originalName: json['original_name'] as String?,
      originCountry: (json['origin_country'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      episodeCount: json['episode_count'] as int?,
      character: json['character'] as String?,
      creditId: json['credit_id'] as String?,
      order: json['order'] as int?,
      mediaType: json['media_type'] as String?,
      department: json['department'] as String?,
      job: json['job'] as String?,
    );
  }

  PersonCreditEntity toEntity() {
    return PersonCreditEntity(
      adult: adult ?? false,
      backdropPath: backdropPath,
      genreIds: genreIds ?? [],
      id: id ?? 0,
      originalLanguage: originalLanguage ?? '',
      originalTitle: originalTitle ?? '',
      overview: overview ?? '',
      popularity: popularity ?? 0.0,
      posterPath: posterPath,
      releaseDate: releaseDate ?? '',
      title: title ?? '',
      video: video ?? false,
      voteAverage: voteAverage ?? 0.0,
      voteCount: voteCount ?? 0,
      firstAirDate: firstAirDate ?? '',
      name: name ?? '',
      originalName: originalName ?? '',
      originCountry: originCountry ?? [],
      episodeCount: episodeCount ?? 0,
      character: character ?? '',
      creditId: creditId ?? '',
      order: order ?? 0,
      mediaType: mediaType ?? '',
      department: department ?? '',
      job: job ?? '',
    );
  }
}
