class MovieDetailsEntity {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final double voteAverage;
  final int? runtime;
  final String? releaseDate;
  final String? tagline;

  final List<GenreEntity> genres;
  final List<ProductionCompanyEntity> productionCompanies;
final List<SpokenLanguageEntity> spokenLanguages;
  MovieDetailsEntity({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    required this.voteAverage,
    this.runtime,
    this.releaseDate,
    this.tagline,
    required this.genres,
    required this.productionCompanies,
    required this.spokenLanguages
  });
}

class GenreEntity {
  final int id;
  final String name;

  GenreEntity({
    required this.id,
    required this.name,
  });
}

class ProductionCompanyEntity {
  final int id;
  final String name;
  final String? logoPath;

  ProductionCompanyEntity({
    required this.id,
    required this.name,
    this.logoPath,
  });
}
class SpokenLanguageEntity {
  final String isoCode;
  final String name;
  final String englishName;

  SpokenLanguageEntity({
    required this.isoCode,
    required this.name,
    required this.englishName,
  });
}