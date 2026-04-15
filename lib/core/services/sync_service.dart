
import 'package:cinefolk/core/network/user_api_service.dart';
import 'package:cinefolk/core/network/users_dio_client.dart';
import 'package:cinefolk/core/services/connectivity_service.dart';
import 'package:cinefolk/database/app_database.dart';
import 'package:cinefolk/database/database_providers.dart';
import 'package:cinefolk/features/users/data/data_sources/local/daos/users_dao.dart';
import 'package:cinefolk/features/users/data/data_sources/remote/users_remote_data_source.dart';
import 'package:cinefolk/features/users/data/users_repo_impl.dart';

class SyncService {
  Future<void> syncUnsyncedUsers() async {
    print('background sync');
    final repo = UsersRepoImpl(
      dao: UserDao(DBProvider.instance), 
            remote: UsersRemoteDataSource(UserApiService(UsersDioClinet())),
      connectivity: ConnectivityService(),
    );
    await repo.syncUnsyncedUsers();
    print('✅ WorkManager: Background sync completed');
  }
}