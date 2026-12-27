
class TvSeasonDetailsEntity {
  final int id;
  final String idString;
  final String airDate;
  final String name;
  final String overview;
  final String posterPath;
  final int seasonNumber;
  final double voteAverage;
  final List<SeasonEpisodeEntity> episodes;
  final List<SeasonNetworkEntity> networks;

  const TvSeasonDetailsEntity({
    this.id = 0,
    this.idString = '',
    this.airDate = '',
    this.name = '',
    this.overview = '',
    this.posterPath = '',
    this.seasonNumber = 0,
    this.voteAverage = 0.0,
    this.episodes = const [],
    this.networks = const [],
  });
}

// Episode Entity

class SeasonEpisodeEntity {
  final String airDate;
  final int episodeNumber;
  final String episodeType;
  final int id;
  final String name;
  final String overview;
  final String productionCode;
  final int runtime;
  final int seasonNumber;
  final int showId;
  final String stillPath;
  final double voteAverage;
  final int voteCount;
  final List<SeasonCrewMemberEntity> crew;
  final List<SeasonGuestStarEntity> guestStars;

  const SeasonEpisodeEntity({
    this.airDate = '',
    this.episodeNumber = 0,
    this.episodeType = '',
    this.id = 0,
    this.name = '',
    this.overview = '',
    this.productionCode = '',
    this.runtime = 0,
    this.seasonNumber = 0,
    this.showId = 0,
    this.stillPath = '',
    this.voteAverage = 0.0,
    this.voteCount = 0,
    this.crew = const [],
    this.guestStars = const [],
  });
}

// Network Entity

class SeasonNetworkEntity {
  final int id;
  final String logoPath;
  final String name;
  final String originCountry;

  const SeasonNetworkEntity({
    this.id = 0,
    this.logoPath = '',
    this.name = '',
    this.originCountry = '',
  });
}

// Crew Entity

class SeasonCrewMemberEntity {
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

  const SeasonCrewMemberEntity({
    this.adult = false,
    this.gender = 0,
    this.id = 0,
    this.knownForDepartment = '',
    this.name = '',
    this.originalName = '',
    this.popularity = 0.0,
    this.profilePath = '',
    this.creditId = '',
    this.department = '',
    this.job = '',
  });
}

// Guest Star Entity

class SeasonGuestStarEntity {
  final bool adult;
  final int gender;
  final int id;
  final String knownForDepartment;
  final String name;
  final String originalName;
  final double popularity;
  final String profilePath;
  final String character;
  final String creditId;
  final int order;

  const SeasonGuestStarEntity({
    this.adult = false,
    this.gender = 0,
    this.id = 0,
    this.knownForDepartment = '',
    this.name = '',
    this.originalName = '',
    this.popularity = 0.0,
    this.profilePath = '',
    this.character = '',
    this.creditId = '',
    this.order = 0,
  });
}
