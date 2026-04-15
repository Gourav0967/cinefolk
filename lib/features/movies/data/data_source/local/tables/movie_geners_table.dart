import 'package:drift/drift.dart';

class MovieGenresTable extends Table {
  IntColumn get movieId => integer()();
  IntColumn get genreId => integer()();

  @override
  Set<Column> get primaryKey => {movieId, genreId};
}