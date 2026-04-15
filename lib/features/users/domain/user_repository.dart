import 'package:cinefolk/features/users/domain/users_entity.dart';

abstract class UserRepository {
  Future<void> addUser(
    String firstName,
    String lastName,
    String? job,
  );

  Stream<List<UserEntity>> watchUsers();

  Future<void> deleteUser(int id);

  Future<void> fetchUsers();

  Future<void> refreshUsers();

  Future<List<UserEntity>> getUsersPaged({
    required int limit,
    required int offset,
  });
}