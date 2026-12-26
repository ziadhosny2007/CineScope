import 'package:cinema_scope/features/details/domain/entities/tv_season_details_entity.dart';




List<T> _parseList<T>(
  dynamic value,
  T Function(Map<String, dynamic>) fromJson,
) {
  if (value is! List) return [];

  return value
      .where((item) => item is Map)
      .map((item) => fromJson(Map<String, dynamic>.from(item as Map)))
      .toList();
}

int _parseInt(dynamic value) {
  if (value is num) return value.toInt();

  return int.tryParse(value?.toString() ?? '') ?? 0;
}

double _parseDouble(dynamic value) {
  if (value is num) return value.toDouble();

  return double.tryParse(value?.toString() ?? '') ?? 0.0;
}


bool _parseBool(dynamic value) {
  if (value is bool) return value;
  if (value is num) return value != 0;

  return value?.toString().toLowerCase() == 'true';
}

// TV Season Details DTO

class TvSeasonDetailsDto {
  final int? id;
  final String? idString;
  final String? airDate;
  final String? name;
  final String? overview;
  final String? posterPath;
  final int? seasonNumber;
  final double? voteAverage;
  final List<SeasonEpisodeDto>? episodes;
  final List<SeasonNetworkDto>? networks;

  const TvSeasonDetailsDto({
    this.id,
    this.idString,
    this.airDate,
    this.name,
    this.overview,
    this.posterPath,
    this.seasonNumber,
    this.voteAverage,
    this.episodes,
    this.networks,
  });

  factory TvSeasonDetailsDto.fromJson(Map<String, dynamic> json) {
    return TvSeasonDetailsDto(
      id: json['id'] == null ? null : _parseInt(json['id']),
      idString: json['_id'] as String?,
      airDate: json['air_date'] as String?,
      name: json['name'] as String?,
      overview: json['overview'] as String?,
      posterPath: json['poster_path'] as String?,
      seasonNumber: json['season_number'] == null
          ? null
          : _parseInt(json['season_number']),
      voteAverage: json['vote_average'] == null
          ? null
          : _parseDouble(json['vote_average']),
      episodes: json['episodes'] == null
          ? null
          : _parseList(json['episodes'], SeasonEpisodeDto.fromJson),
      networks: json['networks'] == null
          ? null
          : _parseList(json['networks'], SeasonNetworkDto.fromJson),
    );
  }

  TvSeasonDetailsEntity toEntity() {
    return TvSeasonDetailsEntity(
      id: id ?? 0,
      idString: idString ?? '',
      airDate: airDate ?? '',
      name: name ?? '',
      overview: overview ?? '',
      posterPath: posterPath ?? '',
      seasonNumber: seasonNumber ?? 0,
      voteAverage: voteAverage ?? 0.0,
      episodes: episodes?.map((e) => e.toEntity()).toList() ?? [],
      networks: networks?.map((e) => e.toEntity()).toList() ?? [],
    );
  }
}

// Season Episode DTO

class SeasonEpisodeDto {
  final String? airDate;
  final int? episodeNumber;
  final String? episodeType;
  final int? id;
  final String? name;
  final String? overview;
  final String? productionCode;
  final int? runtime;
  final int? seasonNumber;
  final int? showId;
  final String? stillPath;
  final double? voteAverage;
  final int? voteCount;
  final List<SeasonCrewMemberDto>? crew;
  final List<SeasonGuestStarDto>? guestStars;

  const SeasonEpisodeDto({
    this.airDate,
    this.episodeNumber,
    this.episodeType,
    this.id,
    this.name,
    this.overview,
    this.productionCode,
    this.runtime,
    this.seasonNumber,
    this.showId,
    this.stillPath,
    this.voteAverage,
    this.voteCount,
    this.crew,
    this.guestStars,
  });

  factory SeasonEpisodeDto.fromJson(Map<String, dynamic> json) {
    return SeasonEpisodeDto(
      airDate: json['air_date'] as String?,
      episodeNumber: json['episode_number'] == null
          ? null
          : _parseInt(json['episode_number']),
      episodeType: json['episode_type'] as String?,
      id: json['id'] == null ? null : _parseInt(json['id']),
      name: json['name'] as String?,
      overview: json['overview'] as String?,
      productionCode: json['production_code'] as String?,
      runtime: json['runtime'] == null ? null : _parseInt(json['runtime']),
      seasonNumber: json['season_number'] == null
          ? null
          : _parseInt(json['season_number']),
      showId: json['show_id'] == null ? null : _parseInt(json['show_id']),
      stillPath: json['still_path'] as String?,
      voteAverage: json['vote_average'] == null
          ? null
          : _parseDouble(json['vote_average']),
      voteCount: json['vote_count'] == null
          ? null
          : _parseInt(json['vote_count']),
      crew: json['crew'] == null
          ? null
          : _parseList(json['crew'], SeasonCrewMemberDto.fromJson),
      guestStars: json['guest_stars'] == null
          ? null
          : _parseList(json['guest_stars'], SeasonGuestStarDto.fromJson),
    );
  }

  SeasonEpisodeEntity toEntity() {
    return SeasonEpisodeEntity(
      airDate: airDate ?? '',
      episodeNumber: episodeNumber ?? 0,
      episodeType: episodeType ?? '',
      id: id ?? 0,
      name: name ?? '',
      overview: overview ?? '',
      productionCode: productionCode ?? '',
      runtime: runtime ?? 0,
      seasonNumber: seasonNumber ?? 0,
      showId: showId ?? 0,
      stillPath: stillPath ?? '',
      voteAverage: voteAverage ?? 0.0,
      voteCount: voteCount ?? 0,
      crew: crew?.map((e) => e.toEntity()).toList() ?? [],
      guestStars: guestStars?.map((e) => e.toEntity()).toList() ?? [],
    );
  }
}

// Network DTO

class SeasonNetworkDto {
  final int? id;
  final String? logoPath;
  final String? name;
  final String? originCountry;

  const SeasonNetworkDto({
    this.id,
    this.logoPath,
    this.name,
    this.originCountry,
  });

  factory SeasonNetworkDto.fromJson(Map<String, dynamic> json) {
    return SeasonNetworkDto(
      id: json['id'] == null ? null : _parseInt(json['id']),
      logoPath: json['logo_path'] as String?,
      name: json['name'] as String?,
      originCountry: json['origin_country'] as String?,
    );
  }

  SeasonNetworkEntity toEntity() {
    return SeasonNetworkEntity(
      id: id ?? 0,
      logoPath: logoPath ?? '',
      name: name ?? '',
      originCountry: originCountry ?? '',
    );
  }
}

// Crew Member DTO

class SeasonCrewMemberDto {
  final bool? adult;
  final int? gender;
  final int? id;
  final String? knownForDepartment;
  final String? name;
  final String? originalName;
  final double? popularity;
  final String? profilePath;
  final String? creditId;
  final String? department;
  final String? job;

  const SeasonCrewMemberDto({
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

  factory SeasonCrewMemberDto.fromJson(Map<String, dynamic> json) {
    return SeasonCrewMemberDto(
      adult: json['adult'] == null ? null : _parseBool(json['adult']),
      gender: json['gender'] == null ? null : _parseInt(json['gender']),
      id: json['id'] == null ? null : _parseInt(json['id']),
      knownForDepartment: json['known_for_department'] as String?,
      name: json['name'] as String?,
      originalName: json['original_name'] as String?,
      popularity: json['popularity'] == null
          ? null
          : _parseDouble(json['popularity']),
      profilePath: json['profile_path'] as String?,
      creditId: json['credit_id'] as String?,
      department: json['department'] as String?,
      job: json['job'] as String?,
    );
  }

  SeasonCrewMemberEntity toEntity() {
    return SeasonCrewMemberEntity(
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
}

// Guest Star DTO

class SeasonGuestStarDto {
  final bool? adult;
  final int? gender;
  final int? id;
  final String? knownForDepartment;
  final String? name;
  final String? originalName;
  final double? popularity;
  final String? profilePath;
  final String? character;
  final String? creditId;
  final int? order;

  const SeasonGuestStarDto({
    this.adult,
    this.gender,
    this.id,
    this.knownForDepartment,
    this.name,
    this.originalName,
    this.popularity,
    this.profilePath,
    this.character,
    this.creditId,
    this.order,
  });

  factory SeasonGuestStarDto.fromJson(Map<String, dynamic> json) {
    return SeasonGuestStarDto(
      adult: json['adult'] == null ? null : _parseBool(json['adult']),
      gender: json['gender'] == null ? null : _parseInt(json['gender']),
      id: json['id'] == null ? null : _parseInt(json['id']),
      knownForDepartment: json['known_for_department'] as String?,
      name: json['name'] as String?,
      originalName: json['original_name'] as String?,
      popularity: json['popularity'] == null
          ? null
          : _parseDouble(json['popularity']),
      profilePath: json['profile_path'] as String?,
      character: json['character'] as String?,
      creditId: json['credit_id'] as String?,
      order: json['order'] == null ? null : _parseInt(json['order']),
    );
  }

  SeasonGuestStarEntity toEntity() {
    return SeasonGuestStarEntity(
      adult: adult ?? false,
      gender: gender ?? 0,
      id: id ?? 0,
      knownForDepartment: knownForDepartment ?? '',
      name: name ?? '',
      originalName: originalName ?? '',
      popularity: popularity ?? 0.0,
      profilePath: profilePath ?? '',
      character: character ?? '',
      creditId: creditId ?? '',
      order: order ?? 0,
    );
  }
}
