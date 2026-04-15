import 'package:cinefolk/database/app_database.dart';
import 'package:cinefolk/features/movies/data/data_source/local/tables/movies_table.dart';
import 'package:cinefolk/features/movies/data/models/movie_model.dart';
import 'package:drift/drift.dart';
part 'movies_dao.g.dart';

@DriftAccessor(tables: [Movies])
class MoviesDao extends DatabaseAccessor<AppDatabase> with _$MoviesDaoMixin {
  MoviesDao(super.db);

  Future<void> insertOrUpdateMovies(List<MovieModel> movies) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(
        db.movies,
        movies.map((m) {
          return MoviesCompanion.insert(
              id: Value(m.id),
              title:m.title,
              overview: Value(m.overview),
              posterPath: Value(m.posterPath),
              voteAverage: Value(m.voteAverage),   
            );
        }),
      );
    });
  }
  Stream<List<Movy>> watchMovies() => select(movies).watch();
}