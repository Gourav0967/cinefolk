import 'package:cinefolk/features/movies/data/models/movie_model.dart';

class MoviesResponseModel {
  final List<MovieModel> movies;
  final int totalPages;

  MoviesResponseModel({
    required this.movies,
    required this.totalPages,
  });

  factory MoviesResponseModel.fromJson(Map<String, dynamic> json) {
    return MoviesResponseModel(
      movies: (json['results'] as List)
          .map((e) => MovieModel.fromJson(e))
          .toList(),
      totalPages: json['total_pages'],
    );
  }
}