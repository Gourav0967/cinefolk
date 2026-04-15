import 'package:cinefolk/core/services/connectivity_service.dart';
import 'package:cinefolk/database/app_database.dart';
import 'package:cinefolk/features/users/data/data_sources/local/daos/users_dao.dart';
import 'package:cinefolk/features/users/data/data_sources/remote/users_remote_data_source.dart';
import 'package:cinefolk/features/users/domain/user_repository.dart';
import 'package:cinefolk/features/users/domain/users_entity.dart';
import 'package:drift/drift.dart';
import 'package:workmanager/workmanager.dart';

class UsersRepoImpl implements UserRepository {
  final UserDao dao;
  final UsersRemoteDataSource remote;
  final ConnectivityService connectivity;

  UsersRepoImpl({
    required this.dao,
    required this.remote,
    required this.connectivity,
  });

  int _currentPage = 1;
  int _totalPages = 1;

  @override
  Future<void> addUser(
    String firstName,
    String lastName,
    String? job,
   
  ) async {
    try {
    final oldId=  await dao.insertUser(
        UsersCompanion(
          firstName: Value(firstName),
          lastName: Value(lastName),
          isSynced: Value(false),
        ),
      );

      if (await connectivity.isInternetConnected()) {
        try {
         final res = await remote.addUser('$firstName $lastName', job??'');
        
          final newId = res['id'] as String? ?? res['_meta']?['id'] as String?;
        if(newId != null){
        await  dao.updateUserWithServerId(localId: oldId, serverId: int.tryParse(newId)??0);
        }
        } catch (e) {
            throw Exception(e);
        }
      }else{
        await Workmanager().registerOneOffTask(
        'sync_unsynced_users',
        'sync_unsynced_users',
        constraints: Constraints(
          networkType: NetworkType.connected,
          requiresBatteryNotLow: true,
        ),
      );
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<void> deleteUser(int id) async {
    try {
      await dao.deleteUser(id);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
@override
  Stream<List<UserEntity>> watchUsers() {
    return dao.watchUsers().map(
          (list) => list
              .map(
                (e) => UserEntity(
                  id: e.id,
                               name: "${e.firstName} ${e.lastName}",

                  avatarUrl: e.avatarUrl,
                  isSynced: e.isSynced,
                ),
              )
              .toList(),
        );
  }

  @override
  Future<void> fetchUsers() async {
    if (_currentPage > _totalPages) return;

    try {
      if (await connectivity.isInternetConnected()) {
        final (users, totalPages) =
            await remote.fetchUsers(_currentPage);
        
        _totalPages = totalPages;
        await dao.insertUsersBatch(
          users.data.map((e) {
            return UsersCompanion(
              id: Value(e.id),
              firstName: Value(e.firstName),
              lastName: Value(e.lastName),
              avatarUrl: Value(e.avatar),
              avatarPath: const Value(null),
              isSynced: const Value(true),
            );
          }).toList(),
        );

        _currentPage++;
      }
    } catch (e) {
      throw Exception(e.toString());
    } 
  }

  @override
  Future<void> refreshUsers() async {
    try {
      _currentPage = 1;
      _totalPages = 1;

      await dao.clearUsers();

      await fetchUsers();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<UserEntity>> getUsersPaged({
    required int limit,
    required int offset,
  }) async {
    try {
      final data = await dao.getUsersPaged(
        limit: limit,
        offset: offset,
      );

      return data
          .map(
            (e) => UserEntity(
              id: e.id,
              name: "${e.firstName} ${e.lastName}",
              avatarUrl: e.avatarUrl,
              isSynced: e.isSynced,
            ),
          )
          .toList();
    } catch (e) {
      throw Exception(e.toString());
    }
  }
  
 Future<void> syncUnsyncedUsers() async {
  if (!await connectivity.isInternetConnected()) return;

  final unsyncedUsers = await dao.getUnsyncedUsers();

  for (final user in unsyncedUsers) {
    try {
      final res = await remote.addUser(
        '${user.firstName} ${user.lastName}',
        user.job ?? '',
      );

      final newId = res['id'] as String? ?? res['_meta']?['id'] as String?;

      if (newId != null) {
     await dao.deleteUser(user.id);
     await dao.insertUser(UsersCompanion(
      firstName: Value(user.firstName),
      lastName: Value(user.lastName),
      job: Value(user.job),
      isSynced: Value(true)
     ));
      }
    } catch (e) {
      print('Failed to sync user ${user.id}: $e');
    }
  }
} 
}