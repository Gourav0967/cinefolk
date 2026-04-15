import 'package:cinefolk/features/users/data/data_sources/local/tables/user_table.dart';
import 'package:drift/drift.dart';
import '../../../../../../database/app_database.dart';

part 'users_dao.g.dart';

@DriftAccessor(tables: [Users])
class UserDao extends DatabaseAccessor<AppDatabase> with _$UserDaoMixin {
  UserDao(AppDatabase db) : super(db);

  Future<int> insertUser(UsersCompanion user) {
    return into(users).insert(user);
  }

  Future<void> updateUserWithServerId({
  required int localId,
  required int serverId,
}) async {
  await (update(users)..where((u) => u.id.equals(localId))).write(
    UsersCompanion(
      isSynced: const Value(true), // 🔥 THIS triggers UI
    ),
  );
}
  Future<List<User>> getUnsyncedUsers() {
  return (select(users)..where((tbl) => tbl.isSynced.equals(false))).get();
}

  Future<void> insertUsersBatch(List<UsersCompanion> userList) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(users, userList);
    });
  }

  Future<List<User>> getUsersPaged({required int limit, required int offset}) {
    return (select(users)
          ..limit(limit, offset: offset)
          ..orderBy([(u) => OrderingTerm.desc(u.id)]))
        .get();
  }

  Stream<List<User>> watchUsersPaged({
    required int limit,
    required int offset,
  }) {
    return (select(users)
          ..limit(limit, offset: offset)
          ..orderBy([(u) => OrderingTerm.desc(u.id)]))
        .watch();
  }

  Future<List<User>> getAllUsers() {
    return (select(users)..orderBy([(u) => OrderingTerm.desc(u.id)])).get();
  }

  Stream<List<User>> watchUsers() {
    return (select(users)..orderBy([(u) => OrderingTerm.asc(u.id)])).watch();
  }

  Future<void> deleteUser(int id) {
    return (delete(users)..where((u) => u.id.equals(id))).go();
  }

  Future<void> clearUsers() {
    return delete(users).go();
  }
}
