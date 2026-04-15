import 'package:drift/drift.dart';

class MovieCompaniesTable extends Table {
  IntColumn get movieId => integer()();
  IntColumn get companyId => integer()();

  @override
  Set<Column> get primaryKey => {movieId, companyId};
}