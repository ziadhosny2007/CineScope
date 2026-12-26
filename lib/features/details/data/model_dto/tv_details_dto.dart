
import 'package:cinema_scope/features/details/domain/entities/tv_details_entity.dart';

Map<String, dynamic> _map(dynamic value) {
  if (value is Map) {
    return Map<String, dynamic>.from(value);
  }
  return {};
}

List<T> _list<T>(dynamic value, T Function(Map<String, dynamic>) fromJson) {
  if (value is! List) return [];

  return value
      .whereType<Map>()
      .map((e) => fromJson(Map<String, dynamic>.from(e)))
      .toList();
}

List<int> _intList(dynamic value) {
  if (value is! List) return [];

  return value.map((e) => int.tryParse(e.toString()) ?? 0).toList();
}

List<String> _stringList(dynamic value) {
  if (value is! List) return [];

  return value.map((e) => e.toString()).toList();
}

int _int(dynamic value) {
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? 0;
}

double _double(dynamic value) {
  if (value is num) return value.toDouble();
  return double.tryParse(value?.toString() ?? '') ?? 0;
}


bool _bool(dynamic value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  return value?.toString() == 'true';
}

// TV Show Details DTO

class TvShowDetailsDto {
  final int? id;
  final String? name;
  final String? originalName;
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final String? firstAirDate;
  final String? lastAirDate;
  final String? status;
  final String? type;
  final String? tagline;
  final String? homepage;
  final String? originalLanguage;
  final String? originCountry;
  final bool? adult;
  final bool? inProduction;
  final double? popularity;
  final double? voteAverage;
  final int? voteCount;
  final int? numberOfSeasons;
  final int? numberOfEpisodes;
  final List<int>? episodeRunTime;
  final List<String>? languages;
  final List<GenreDto>? genres;
  final List<CreatedByDto>? createdBy;
  final List<NetworkDto>? networks;
  final List<ProductionCompanyDto>? productionCompanies;
  final List<ProductionCountryDto>? productionCountries;
  final List<SpokenLanguageDto>? spokenLanguages;
  final List<SeasonDto>? seasons;
  final EpisodeDto? lastEpisodeToAir;
  final EpisodeDto? nextEpisodeToAir;
  final CreditsDto? credits;
  final List<VideoDto>? videos;
  final List<SimilarShowDto>? similar;

  const TvShowDetailsDto({
    this.id,
    this.name,
    this.originalName,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.firstAirDate,
    this.lastAirDate,
    this.status,
    this.type,
    this.tagline,
    this.homepage,
    this.originalLanguage,
    this.originCountry,
    this.adult,
    this.inProduction,
    this.popularity,
    this.voteAverage,
    this.voteCount,
    this.numberOfSeasons,
    this.numberOfEpisodes,
    this.episodeRunTime,
    this.languages,
    this.genres,
    this.createdBy,
    this.networks,
    this.productionCompanies,
    this.productionCountries,
    this.spokenLanguages,
    this.seasons,
    this.lastEpisodeToAir,
    this.nextEpisodeToAir,
    this.credits,
    this.videos,
    this.similar,
  });

  factory TvShowDetailsDto.fromJson(Map<String, dynamic> json) {
    final videosJson = _map(json['videos']);
    final similarJson = _map(json['similar']);
    final creditsJson = _map(json['credits']);

    return TvShowDetailsDto(
      id: json['id'] == null ? null : _int(json['id']),
      name: json['name'] as String?,
      originalName: json['original_name'] as String?,
      overview: json['overview'] as String?,
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      firstAirDate: json['first_air_date'] as String?,
      lastAirDate: json['last_air_date'] as String?,
      status: json['status'] as String?,
      type: json['type'] as String?,
      tagline: json['tagline'] as String?,
      homepage: json['homepage'] as String?,
      originalLanguage: json['original_language'] as String?,
      originCountry: json['origin_country'] is List
          ? (json['origin_country'] as List).join(',')
          : json['origin_country']?.toString(),
      adult: json['adult'] == null ? null : _bool(json['adult']),
      inProduction: json['in_production'] == null
          ? null
          : _bool(json['in_production']),
      popularity: json['popularity'] == null
          ? null
          : _double(json['popularity']),
      voteAverage: json['vote_average'] == null
          ? null
          : _double(json['vote_average']),
      voteCount: json['vote_count'] == null ? null : _int(json['vote_count']),
      numberOfSeasons: json['number_of_seasons'] == null
          ? null
          : _int(json['number_of_seasons']),
      numberOfEpisodes: json['number_of_episodes'] == null
          ? null
          : _int(json['number_of_episodes']),
      episodeRunTime: json['episode_run_time'] == null
          ? null
          : _intList(json['episode_run_time']),
      languages: json['languages'] == null
          ? null
          : _stringList(json['languages']),
      genres: json['genres'] == null
          ? null
          : _list(json['genres'], GenreDto.fromJson),
      createdBy: json['created_by'] == null
          ? null
          : _list(json['created_by'], CreatedByDto.fromJson),
      networks: json['networks'] == null
          ? null
          : _list(json['networks'], NetworkDto.fromJson),
      productionCompanies: json['production_companies'] == null
          ? null
          : _list(json['production_companies'], ProductionCompanyDto.fromJson),
      productionCountries: json['production_countries'] == null
          ? null
          : _list(json['production_countries'], ProductionCountryDto.fromJson),
      spokenLanguages: json['spoken_languages'] == null
          ? null
          : _list(json['spoken_languages'], SpokenLanguageDto.fromJson),
      seasons: json['seasons'] == null
          ? null
          : _list(json['seasons'], SeasonDto.fromJson),
      lastEpisodeToAir: json['last_episode_to_air'] == null
          ? null
          : EpisodeDto.fromJson(_map(json['last_episode_to_air'])),
      nextEpisodeToAir: json['next_episode_to_air'] == null
          ? null
          : EpisodeDto.fromJson(_map(json['next_episode_to_air'])),
      credits: json['credits'] == null
          ? null
          : CreditsDto.fromJson(creditsJson),
      videos: videosJson['results'] == null
          ? null
          : _list(videosJson['results'], VideoDto.fromJson),
      similar: similarJson['results'] == null
          ? null
          : _list(similarJson['results'], SimilarShowDto.fromJson),
    );
  }

  TvShowDetailsEntity toEntity() {
    return TvShowDetailsEntity(
      id: id ?? 0,
      name: name ?? '',
      originalName: originalName ?? '',
      overview: overview ?? '',
      posterPath: posterPath ?? '',
      backdropPath: backdropPath ?? '',
      firstAirDate: firstAirDate ?? '',
      lastAirDate: lastAirDate ?? '',
      status: status ?? '',
      type: type ?? '',
      tagline: tagline ?? '',
      homepage: homepage ?? '',
      originalLanguage: originalLanguage ?? '',
      originCountry: originCountry ?? '',
      adult: adult ?? false,
      inProduction: inProduction ?? false,
      popularity: popularity ?? 0,
      voteAverage: voteAverage ?? 0,
      voteCount: voteCount ?? 0,
      numberOfSeasons: numberOfSeasons ?? 0,
      numberOfEpisodes: numberOfEpisodes ?? 0,
      episodeRunTime: episodeRunTime ?? [],
      languages: languages ?? [],
      genres: genres?.map((e) => e.toEntity()).toList() ?? [],
      createdBy: createdBy?.map((e) => e.toEntity()).toList() ?? [],
      networks: networks?.map((e) => e.toEntity()).toList() ?? [],
      productionCompanies:
          productionCompanies?.map((e) => e.toEntity()).toList() ?? [],
      productionCountries:
          productionCountries?.map((e) => e.toEntity()).toList() ?? [],
      spokenLanguages: spokenLanguages?.map((e) => e.toEntity()).toList() ?? [],
      seasons: seasons?.map((e) => e.toEntity()).toList() ?? [],
      lastEpisodeToAir: lastEpisodeToAir?.toEntity() ?? const EpisodeEntity(),
      nextEpisodeToAir: nextEpisodeToAir?.toEntity() ?? const EpisodeEntity(),
      credits: credits?.toEntity() ?? const CreditsEntity(),
      videos: videos?.map((e) => e.toEntity()).toList() ?? [],
      similar: similar?.map((e) => e.toEntity()).toList() ?? [],
    );
  }
}

// Genre DTO

class GenreDto {
  final int? id;
  final String? name;

  const GenreDto({this.id, this.name});

  factory GenreDto.fromJson(Map<String, dynamic> json) {
    return GenreDto(
      id: json['id'] == null ? null : _int(json['id']),
      name: json['name'] as String?,
    );
  }

  GenreEntity toEntity() {
    return GenreEntity(id: id ?? 0, name: name ?? '');
  }
}

// Created By DTO

class CreatedByDto {
  final int? id;
  final String? creditId;
  final String? name;
  final String? originalName;
  final int? gender;
  final String? profilePath;

  const CreatedByDto({
    this.id,
    this.creditId,
    this.name,
    this.originalName,
    this.gender,
    this.profilePath,
  });

  factory CreatedByDto.fromJson(Map<String, dynamic> json) {
    return CreatedByDto(
      id: json['id'] == null ? null : _int(json['id']),
      creditId: json['credit_id'] as String?,
      name: json['name'] as String?,
      originalName: json['original_name'] as String?,
      gender: json['gender'] == null ? null : _int(json['gender']),
      profilePath: json['profile_path'] as String?,
    );
  }

  CreatedByEntity toEntity() {
    return CreatedByEntity(
      id: id ?? 0,
      creditId: creditId ?? '',
      name: name ?? '',
      originalName: originalName ?? '',
      gender: gender ?? 0,
      profilePath: profilePath ?? '',
    );
  }
}

// Network DTO

class NetworkDto {
  final int? id;
  final String? name;
  final String? logoPath;
  final String? originCountry;

  const NetworkDto({this.id, this.name, this.logoPath, this.originCountry});

  factory NetworkDto.fromJson(Map<String, dynamic> json) {
    return NetworkDto(
      id: json['id'] == null ? null : _int(json['id']),
      name: json['name'] as String?,
      logoPath: json['logo_path'] as String?,
      originCountry: json['origin_country'] as String?,
    );
  }

  NetworkEntity toEntity() {
    return NetworkEntity(
      id: id ?? 0,
      name: name ?? '',
      logoPath: logoPath ?? '',
      originCountry: originCountry ?? '',
    );
  }
}

// Production Company DTO

class ProductionCompanyDto {
  final int? id;
  final String? name;
  final String? logoPath;
  final String? originCountry;

  const ProductionCompanyDto({
    this.id,
    this.name,
    this.logoPath,
    this.originCountry,
  });

  factory ProductionCompanyDto.fromJson(Map<String, dynamic> json) {
    return ProductionCompanyDto(
      id: json['id'] == null ? null : _int(json['id']),
      name: json['name'] as String?,
      logoPath: json['logo_path'] as String?,
      originCountry: json['origin_country'] as String?,
    );
  }

  ProductionCompanyEntity toEntity() {
    return ProductionCompanyEntity(
      id: id ?? 0,
      name: name ?? '',
      logoPath: logoPath ?? '',
      originCountry: originCountry ?? '',
    );
  }
}

// Production Country DTO

class ProductionCountryDto {
  final String? iso31661;
  final String? name;

  const ProductionCountryDto({this.iso31661, this.name});

  factory ProductionCountryDto.fromJson(Map<String, dynamic> json) {
    return ProductionCountryDto(
      iso31661: json['iso_3166_1'] as String?,
      name: json['name'] as String?,
    );
  }

  ProductionCountryEntity toEntity() {
    return ProductionCountryEntity(iso31661: iso31661 ?? '', name: name ?? '');
  }
}

// Spoken Language DTO

class SpokenLanguageDto {
  final String? englishName;
  final String? iso6391;
  final String? name;

  const SpokenLanguageDto({this.englishName, this.iso6391, this.name});

  factory SpokenLanguageDto.fromJson(Map<String, dynamic> json) {
    return SpokenLanguageDto(
      englishName: json['english_name'] as String?,
      iso6391: json['iso_639_1'] as String?,
      name: json['name'] as String?,
    );
  }

  SpokenLanguageEntity toEntity() {
    return SpokenLanguageEntity(
      englishName: englishName ?? '',
      iso6391: iso6391 ?? '',
      name: name ?? '',
    );
  }
}

// Season DTO

class SeasonDto {
  final int? id;
  final String? name;
  final String? overview;
  final String? airDate;
  final String? posterPath;
  final int? seasonNumber;
  final int? episodeCount;
  final double? voteAverage;

  const SeasonDto({
    this.id,
    this.name,
    this.overview,
    this.airDate,
    this.posterPath,
    this.seasonNumber,
    this.episodeCount,
    this.voteAverage,
  });

  factory SeasonDto.fromJson(Map<String, dynamic> json) {
    return SeasonDto(
      id: json['id'] == null ? null : _int(json['id']),
      name: json['name'] as String?,
      overview: json['overview'] as String?,
      airDate: json['air_date'] as String?,
      posterPath: json['poster_path'] as String?,
      seasonNumber: json['season_number'] == null
          ? null
          : _int(json['season_number']),
      episodeCount: json['episode_count'] == null
          ? null
          : _int(json['episode_count']),
      voteAverage: json['vote_average'] == null
          ? null
          : _double(json['vote_average']),
    );
  }

  SeasonEntity toEntity() {
    return SeasonEntity(
      id: id ?? 0,
      name: name ?? '',
      overview: overview ?? '',
      airDate: airDate ?? '',
      posterPath: posterPath ?? '',
      seasonNumber: seasonNumber ?? 0,
      episodeCount: episodeCount ?? 0,
      voteAverage: voteAverage ?? 0,
    );
  }
}

// Episode DTO
// Reusable for last/next episode and Season Details response.

class EpisodeDto {
  final int? id;
  final String? name;
  final String? overview;
  final String? airDate;
  final String? episodeType;
  final String? productionCode;
  final String? stillPath;
  final int? episodeNumber;
  final int? seasonNumber;
  final int? showId;
  final int? runtime;
  final int? voteCount;
  final double? voteAverage;
  final List<CrewMemberDto>? crew;
  final List<CastMemberDto>? guestStars;
  final List<VideoDto>? videos;

  const EpisodeDto({
    this.id,
    this.name,
    this.overview,
    this.airDate,
    this.episodeType,
    this.productionCode,
    this.stillPath,
    this.episodeNumber,
    this.seasonNumber,
    this.showId,
    this.runtime,
    this.voteCount,
    this.voteAverage,
    this.crew,
    this.guestStars,
    this.videos,
  });

  factory EpisodeDto.fromJson(Map<String, dynamic> json) {
    final videosJson = _map(json['videos']);

    return EpisodeDto(
      id: json['id'] == null ? null : _int(json['id']),
      name: json['name'] as String?,
      overview: json['overview'] as String?,
      airDate: json['air_date'] as String?,
      episodeType: json['episode_type'] as String?,
      productionCode: json['production_code'] as String?,
      stillPath: json['still_path'] as String?,
      episodeNumber: json['episode_number'] == null
          ? null
          : _int(json['episode_number']),
      seasonNumber: json['season_number'] == null
          ? null
          : _int(json['season_number']),
      showId: json['show_id'] == null ? null : _int(json['show_id']),
      runtime: json['runtime'] == null ? null : _int(json['runtime']),
      voteCount: json['vote_count'] == null ? null : _int(json['vote_count']),
      voteAverage: json['vote_average'] == null
          ? null
          : _double(json['vote_average']),
      crew: json['crew'] == null
          ? null
          : _list(json['crew'], CrewMemberDto.fromJson),
      guestStars: json['guest_stars'] == null
          ? null
          : _list(json['guest_stars'], CastMemberDto.fromJson),
      videos: videosJson['results'] == null
          ? null
          : _list(videosJson['results'], VideoDto.fromJson),
    );
  }

  EpisodeEntity toEntity() {
    return EpisodeEntity(
      id: id ?? 0,
      name: name ?? '',
      overview: overview ?? '',
      airDate: airDate ?? '',
      episodeType: episodeType ?? '',
      productionCode: productionCode ?? '',
      stillPath: stillPath ?? '',
      episodeNumber: episodeNumber ?? 0,
      seasonNumber: seasonNumber ?? 0,
      showId: showId ?? 0,
      runtime: runtime ?? 0,
      voteCount: voteCount ?? 0,
      voteAverage: voteAverage ?? 0,
      crew: crew?.map((e) => e.toEntity()).toList() ?? [],
      guestStars: guestStars?.map((e) => e.toEntity()).toList() ?? [],
      videos: videos?.map((e) => e.toEntity()).toList() ?? [],
    );
  }
}

// Credits DTO

class CreditsDto {
  final List<CastMemberDto>? cast;
  final List<CrewMemberDto>? crew;

  const CreditsDto({this.cast, this.crew});

  factory CreditsDto.fromJson(Map<String, dynamic> json) {
    return CreditsDto(
      cast: json['cast'] == null
          ? null
          : _list(json['cast'], CastMemberDto.fromJson),
      crew: json['crew'] == null
          ? null
          : _list(json['crew'], CrewMemberDto.fromJson),
    );
  }

  CreditsEntity toEntity() {
    return CreditsEntity(
      cast: cast?.map((e) => e.toEntity()).toList() ?? [],
      crew: crew?.map((e) => e.toEntity()).toList() ?? [],
    );
  }
}

// Cast Member DTO

class CastMemberDto {
  final bool? adult;
  final int? id;
  final int? gender;
  final String? knownForDepartment;
  final String? name;
  final String? originalName;
  final double? popularity;
  final String? profilePath;
  final int? castId;
  final String? character;
  final String? creditId;
  final int? order;
  final String? department;
  final String? job;

  const CastMemberDto({
    this.adult,
    this.id,
    this.gender,
    this.knownForDepartment,
    this.name,
    this.originalName,
    this.popularity,
    this.profilePath,
    this.castId,
    this.character,
    this.creditId,
    this.order,
    this.department,
    this.job,
  });

  factory CastMemberDto.fromJson(Map<String, dynamic> json) {
    return CastMemberDto(
      adult: json['adult'] == null ? null : _bool(json['adult']),
      id: json['id'] == null ? null : _int(json['id']),
      gender: json['gender'] == null ? null : _int(json['gender']),
      knownForDepartment: json['known_for_department'] as String?,
      name: json['name'] as String?,
      originalName: json['original_name'] as String?,
      popularity: json['popularity'] == null
          ? null
          : _double(json['popularity']),
      profilePath: json['profile_path'] as String?,
      castId: json['cast_id'] == null ? null : _int(json['cast_id']),
      character: json['character'] as String?,
      creditId: json['credit_id'] as String?,
      order: json['order'] == null ? null : _int(json['order']),
      department: json['department'] as String?,
      job: json['job'] as String?,
    );
  }

  CastMemberEntity toEntity() {
    return CastMemberEntity(
      adult: adult ?? false,
      id: id ?? 0,
      gender: gender ?? 0,
      knownForDepartment: knownForDepartment ?? '',
      name: name ?? '',
      originalName: originalName ?? '',
      popularity: popularity ?? 0,
      profilePath: profilePath ?? '',
      castId: castId ?? 0,
      character: character ?? '',
      creditId: creditId ?? '',
      order: order ?? 0,
      department: department ?? '',
      job: job ?? '',
    );
  }
}

// Crew Member DTO

class CrewMemberDto {
  final bool? adult;
  final int? id;
  final int? gender;
  final String? knownForDepartment;
  final String? name;
  final String? originalName;
  final double? popularity;
  final String? profilePath;
  final String? creditId;
  final String? department;
  final String? job;

  const CrewMemberDto({
    this.adult,
    this.id,
    this.gender,
    this.knownForDepartment,
    this.name,
    this.originalName,
    this.popularity,
    this.profilePath,
    this.creditId,
    this.department,
    this.job,
  });

  factory CrewMemberDto.fromJson(Map<String, dynamic> json) {
    return CrewMemberDto(
      adult: json['adult'] == null ? null : _bool(json['adult']),
      id: json['id'] == null ? null : _int(json['id']),
      gender: json['gender'] == null ? null : _int(json['gender']),
      knownForDepartment: json['known_for_department'] as String?,
      name: json['name'] as String?,
      originalName: json['original_name'] as String?,
      popularity: json['popularity'] == null
          ? null
          : _double(json['popularity']),
      profilePath: json['profile_path'] as String?,
      creditId: json['credit_id'] as String?,
      department: json['department'] as String?,
      job: json['job'] as String?,
    );
  }

  CrewMemberEntity toEntity() {
    return CrewMemberEntity(
      adult: adult ?? false,
      id: id ?? 0,
      gender: gender ?? 0,
      knownForDepartment: knownForDepartment ?? '',
      name: name ?? '',
      originalName: originalName ?? '',
      popularity: popularity ?? 0,
      profilePath: profilePath ?? '',
      creditId: creditId ?? '',
      department: department ?? '',
      job: job ?? '',
    );
  }
}

// Video DTO

class VideoDto {
  final String? id;
  final String? name;
  final String? key;
  final String? site;
  final int? size;
  final String? type;
  final bool? official;
  final String? publishedAt;
  final String? iso6391;
  final String? iso31661;

  const VideoDto({
    this.id,
    this.name,
    this.key,
    this.site,
    this.size,
    this.type,
    this.official,
    this.publishedAt,
    this.iso6391,
    this.iso31661,
  });

  factory VideoDto.fromJson(Map<String, dynamic> json) {
    return VideoDto(
      id: json['id'] as String?,
      name: json['name'] as String?,
      key: json['key'] as String?,
      site: json['site'] as String?,
      size: json['size'] == null ? null : _int(json['size']),
      type: json['type'] as String?,
      official: json['official'] == null ? null : _bool(json['official']),
      publishedAt: json['published_at'] as String?,
      iso6391: json['iso_639_1'] as String?,
      iso31661: json['iso_3166_1'] as String?,
    );
  }

  VideoEntity toEntity() {
    return VideoEntity(
      id: id ?? '',
      name: name ?? '',
      key: key ?? '',
      site: site ?? '',
      size: size ?? 0,
      type: type ?? '',
      official: official ?? false,
      publishedAt: publishedAt ?? '',
      iso6391: iso6391 ?? '',
      iso31661: iso31661 ?? '',
    );
  }
}

// Similar Shows DTO

class SimilarShowDto {
  final int? id;
  final String? name;
  final String? originalName;
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final String? firstAirDate;
  final double? popularity;
  final double? voteAverage;
  final int? voteCount;
  final List<int>? genreIds;

  const SimilarShowDto({
    this.id,
    this.name,
    this.originalName,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.firstAirDate,
    this.popularity,
    this.voteAverage,
    this.voteCount,
    this.genreIds,
  });

  factory SimilarShowDto.fromJson(Map<String, dynamic> json) {
    return SimilarShowDto(
      id: json['id'] == null ? null : _int(json['id']),
      name: json['name'] as String?,
      originalName: json['original_name'] as String?,
      overview: json['overview'] as String?,
      posterPath: json['poster_path'] as String?,
      backdropPath: json['backdrop_path'] as String?,
      firstAirDate: json['first_air_date'] as String?,
      popularity: json['popularity'] == null
          ? null
          : _double(json['popularity']),
      voteAverage: json['vote_average'] == null
          ? null
          : _double(json['vote_average']),
      voteCount: json['vote_count'] == null ? null : _int(json['vote_count']),
      genreIds: json['genre_ids'] == null ? null : _intList(json['genre_ids']),
    );
  }

  SimilarShowEntity toEntity() {
    return SimilarShowEntity(
      id: id ?? 0,
      name: name ?? '',
      originalName: originalName ?? '',
      overview: overview ?? '',
      posterPath: posterPath ?? '',
      backdropPath: backdropPath ?? '',
      firstAirDate: firstAirDate ?? '',
      popularity: popularity ?? 0,
      voteAverage: voteAverage ?? 0,
      voteCount: voteCount ?? 0,
      genreIds: genreIds ?? [],
    );
  }
}
