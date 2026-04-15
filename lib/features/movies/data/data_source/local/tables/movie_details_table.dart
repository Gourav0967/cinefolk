import 'package:drift/drift.dart';

class MovieDetailsTable extends Table {
  IntColumn get id => integer()();
  TextColumn get title => text()();
  TextColumn get overview => text()();
  TextColumn get posterPath => text().nullable()();
  RealColumn get voteAverage => real()();

  IntColumn get runtime => integer().nullable()();
  TextColumn get releaseDate => text().nullable()();
  TextColumn get tagline => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}