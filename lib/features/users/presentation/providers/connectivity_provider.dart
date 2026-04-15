import 'package:cinefolk/core/services/connectivity_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final connectivityProvider = Provider((ref){
  return ConnectivityService();
});