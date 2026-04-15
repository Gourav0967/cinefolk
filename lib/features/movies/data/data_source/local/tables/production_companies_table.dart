import 'package:drift/drift.dart';

class ProductionCompaniesTable extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get logoPath => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}