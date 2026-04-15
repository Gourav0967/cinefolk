
import 'package:cinefolk/database/app_database.dart';
import 'package:cinefolk/features/movies/data/data_source/local/daos/book_marks_dao.dart';
import 'package:cinefolk/features/movies/data/data_source/local/daos/movie_details_dao.dart';
import 'package:cinefolk/features/movies/data/data_source/local/daos/movies_dao.dart';
import 'package:cinefolk/features/users/data/data_sources/local/daos/users_dao.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class DBProvider {
  static final AppDatabase _db = AppDatabase();

  static AppDatabase get instance => _db;
}
final databaseProvide = Provider<AppDatabase>((ref){
  return DBProvider.instance;
});


final usersDaoProvider = Provider<UserDao>((ref){
  final db = ref.read(databaseProvide);
  return UserDao(db);
});

final moviesDaoProvider = Provider((ref){
  final db = ref.read(databaseProvide);
  return MoviesDao(db);
});

final movieDetailsDaoProvider = Provider((ref){
  final db = ref.read(databaseProvide);
  return MovieDetailsDao(db);
});

final bookMarksDaoProvider = Provider((ref){
  final db = ref.read(databaseProvide);
  
  return BookMarksDao(db);
});