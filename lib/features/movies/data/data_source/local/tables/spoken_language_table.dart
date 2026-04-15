import 'package:drift/drift.dart';

class SpokenLanguagesTable extends Table {
  TextColumn get isoCode => text()();
  TextColumn get name => text()();
  TextColumn get englishName => text()();

  @override
  Set<Column> get primaryKey => {isoCode};
}