import 'package:cinefolk/features/movies/data/models/genre_model.dart';
import 'package:cinefolk/features/movies/data/models/production_company_model.dart';
import 'package:cinefolk/features/movies/data/models/spoken_language_model.dart';

class MovieDetailsModel {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;

  final int? runtime;
  final String? releaseDate;
  final String? tagline;

  final int? budget;
  final int? revenue;

  final List<GenreModel> genres;
  final List<ProductionCompanyModel> productionCompanies;
  final List<SpokenLanguageModel> spokenLanguages;

  MovieDetailsModel({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    required this.voteAverage,
    this.runtime,
    this.releaseDate,
    this.tagline,
    this.budget,
    this.revenue,
    required this.genres,
    required this.productionCompanies,
    required this.spokenLanguages,
  });

  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailsModel(
      id: json['id'],
      title: json['title'],
      overview: json['overview'],
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      voteAverage: (json['vote_average'] as num).toDouble(),
      runtime: json['runtime'],
      releaseDate: json['release_date'],
      tagline: json['tagline'],
      budget: json['budget'],
      revenue: json['revenue'],
      genres: (json['genres'] as List)
          .map((e) => GenreModel.fromJson(e))
          .toList(),
      productionCompanies: (json['production_companies'] as List)
          .map((e) => ProductionCompanyModel.fromJson(e))
          .toList(),
      spokenLanguages: (json['spoken_languages'] as List)
          .map((e) => SpokenLanguageModel.fromJson(e))
          .toList(),
    );
  }
}