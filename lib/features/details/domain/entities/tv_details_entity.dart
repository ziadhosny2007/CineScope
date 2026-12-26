
class TvShowDetailsEntity {
  final int id;
  final String name;
  final String originalName;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final String firstAirDate;
  final String lastAirDate;
  final String status;
  final String type;
  final String tagline;
  final String homepage;
  final String originalLanguage;
  final String originCountry;
  final bool adult;
  final bool inProduction;
  final double popularity;
  final double voteAverage;
  final int voteCount;
  final int numberOfSeasons;
  final int numberOfEpisodes;
  final List<int> episodeRunTime;
  final List<String> languages;
  final List<GenreEntity> genres;
  final List<CreatedByEntity> createdBy;
  final List<NetworkEntity> networks;
  final List<ProductionCompanyEntity> productionCompanies;
  final List<ProductionCountryEntity> productionCountries;
  final List<SpokenLanguageEntity> spokenLanguages;
  final List<SeasonEntity> seasons;
  final EpisodeEntity lastEpisodeToAir;
  final EpisodeEntity nextEpisodeToAir;
  final CreditsEntity credits;
  final List<VideoEntity> videos;
  final List<SimilarShowEntity> similar;

  const TvShowDetailsEntity({
    this.id = 0,
    this.name = '',
    this.originalName = '',
    this.overview = '',
    this.posterPath = '',
    this.backdropPath = '',
    this.firstAirDate = '',
    this.lastAirDate = '',
    this.status = '',
    this.type = '',
    this.tagline = '',
    this.homepage = '',
    this.originalLanguage = '',
    this.originCountry = '',
    this.adult = false,
    this.inProduction = false,
    this.popularity = 0,
    this.voteAverage = 0,
    this.voteCount = 0,
    this.numberOfSeasons = 0,
    this.numberOfEpisodes = 0,
    this.episodeRunTime = const [],
    this.languages = const [],
    this.genres = const [],
    this.createdBy = const [],
    this.networks = const [],
    this.productionCompanies = const [],
    this.productionCountries = const [],
    this.spokenLanguages = const [],
    this.seasons = const [],
    this.lastEpisodeToAir = const EpisodeEntity(),
    this.nextEpisodeToAir = const EpisodeEntity(),
    this.credits = const CreditsEntity(),
    this.videos = const [],
    this.similar = const [],
  });
}

class GenreEntity {
  final int id;
  final String name;

  const GenreEntity({
    this.id = 0,
    this.name = '',
  });
}

class CreatedByEntity {
  final int id;
  final String creditId;
  final String name;
  final String originalName;
  final int gender;
  final String profilePath;

  const CreatedByEntity({
    this.id = 0,
    this.creditId = '',
    this.name = '',
    this.originalName = '',
    this.gender = 0,
    this.profilePath = '',
  });
}

class NetworkEntity {
  final int id;
  final String name;
  final String logoPath;
  final String originCountry;

  const NetworkEntity({
    this.id = 0,
    this.name = '',
    this.logoPath = '',
    this.originCountry = '',
  });
}

class ProductionCompanyEntity {
  final int id;
  final String name;
  final String logoPath;
  final String originCountry;

  const ProductionCompanyEntity({
    this.id = 0,
    this.name = '',
    this.logoPath = '',
    this.originCountry = '',
  });
}

class ProductionCountryEntity {
  final String iso31661;
  final String name;

  const ProductionCountryEntity({
    this.iso31661 = '',
    this.name = '',
  });
}

class SpokenLanguageEntity {
  final String englishName;
  final String iso6391;
  final String name;

  const SpokenLanguageEntity({
    this.englishName = '',
    this.iso6391 = '',
    this.name = '',
  });
}

class SeasonEntity {
  final int id;
  final String name;
  final String overview;
  final String airDate;
  final String posterPath;
  final int seasonNumber;
  final int episodeCount;
  final double voteAverage;

  const SeasonEntity({
    this.id = 0,
    this.name = '',
    this.overview = '',
    this.airDate = '',
    this.posterPath = '',
    this.seasonNumber = 0,
    this.episodeCount = 0,
    this.voteAverage = 0,
  });
}

class EpisodeEntity {
  final int id;
  final String name;
  final String overview;
  final String airDate;
  final String episodeType;
  final String productionCode;
  final String stillPath;
  final int episodeNumber;
  final int seasonNumber;
  final int showId;
  final int runtime;
  final int voteCount;
  final double voteAverage;
  final List<CrewMemberEntity> crew;
  final List<CastMemberEntity> guestStars;
  final List<VideoEntity> videos;

  const EpisodeEntity({
    this.id = 0,
    this.name = '',
    this.overview = '',
    this.airDate = '',
    this.episodeType = '',
    this.productionCode = '',
    this.stillPath = '',
    this.episodeNumber = 0,
    this.seasonNumber = 0,
    this.showId = 0,
    this.runtime = 0,
    this.voteCount = 0,
    this.voteAverage = 0,
    this.crew = const [],
    this.guestStars = const [],
    this.videos = const [],
  });
}

class CreditsEntity {
  final List<CastMemberEntity> cast;
  final List<CrewMemberEntity> crew;

  const CreditsEntity({
    this.cast = const [],
    this.crew = const [],
  });
}

class CastMemberEntity {
  final bool adult;
  final int id;
  final int gender;
  final String knownForDepartment;
  final String name;
  final String originalName;
  final double popularity;
  final String profilePath;
  final int castId;
  final String character;
  final String creditId;
  final int order;
  final String department;
  final String job;

  const CastMemberEntity({
    this.adult = false,
    this.id = 0,
    this.gender = 0,
    this.knownForDepartment = '',
    this.name = '',
    this.originalName = '',
    this.popularity = 0,
    this.profilePath = '',
    this.castId = 0,
    this.character = '',
    this.creditId = '',
    this.order = 0,
    this.department = '',
    this.job = '',
  });
}

class CrewMemberEntity {
  final bool adult;
  final int id;
  final int gender;
  final String knownForDepartment;
  final String name;
  final String originalName;
  final double popularity;
  final String profilePath;
  final String creditId;
  final String department;
  final String job;

  const CrewMemberEntity({
    this.adult = false,
    this.id = 0,
    this.gender = 0,
    this.knownForDepartment = '',
    this.name = '',
    this.originalName = '',
    this.popularity = 0,
    this.profilePath = '',
    this.creditId = '',
    this.department = '',
    this.job = '',
  });
}

class VideoEntity {
  final String id;
  final String name;
  final String key;
  final String site;
  final int size;
  final String type;
  final bool official;
  final String publishedAt;
  final String iso6391;
  final String iso31661;

  const VideoEntity({
    this.id = '',
    this.name = '',
    this.key = '',
    this.site = '',
    this.size = 0,
    this.type = '',
    this.official = false,
    this.publishedAt = '',
    this.iso6391 = '',
    this.iso31661 = '',
  });
}

class SimilarShowEntity {
  final int id;
  final String name;
  final String originalName;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final String firstAirDate;
  final double popularity;
  final double voteAverage;
  final int voteCount;
  final List<int> genreIds;

  const SimilarShowEntity({
    this.id = 0,
    this.name = '',
    this.originalName = '',
    this.overview = '',
    this.posterPath = '',
    this.backdropPath = '',
    this.firstAirDate = '',
    this.popularity = 0,
    this.voteAverage = 0,
    this.voteCount = 0,
    this.genreIds = const [],
  });
}
