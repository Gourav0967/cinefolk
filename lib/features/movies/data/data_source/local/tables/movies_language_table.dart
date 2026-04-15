import 'package:drift/drift.dart';

class MovieLanguagesTable extends Table {
  IntColumn get movieId => integer()();
  TextColumn get languageCode => text()();

  @override
  Set<Column> get primaryKey => {movieId, languageCode};
}