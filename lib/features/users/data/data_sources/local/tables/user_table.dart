import 'package:drift/drift.dart';

class Users extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get firstName => text()();
  TextColumn get lastName => text()();
  TextColumn get avatarUrl => text().nullable()(); 
  TextColumn get avatarPath => text().nullable()(); 
TextColumn get job => text().nullable()();
  BoolColumn get isSynced => boolean().withDefault(const Constant(false))();
}
