
import 'package:cinefolk/core/services/sync_service.dart';
import 'package:workmanager/workmanager.dart';

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    if (task == 'sync_unsynced_users') {
      final syncService = SyncService();
      await syncService.syncUnsyncedUsers();
    }
    return true;
  });
}