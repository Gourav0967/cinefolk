// app_database.dart
import 'package:cinefolk/features/movies/data/data_source/local/daos/movie_details_dao.dart';
import 'package:cinefolk/features/movies/data/data_source/local/daos/movies_dao.dart';
import 'package:cinefolk/features/movies/data/data_source/local/tables/book_mark_table.dart';
import 'package:cinefolk/features/movies/data/data_source/local/tables/genres_table.dart';
import 'package:cinefolk/features/movies/data/data_source/local/tables/movie_companies_table.dart';
import 'package:cinefolk/features/movies/data/data_source/local/tables/movie_details_table.dart';
import 'package:cinefolk/features/movies/data/data_source/local/tables/movie_geners_table.dart';
import 'package:cinefolk/features/movies/data/data_source/local/tables/movies_language_table.dart';
import 'package:cinefolk/features/movies/data/data_source/local/tables/movies_table.dart';
import 'package:cinefolk/features/movies/data/data_source/local/tables/production_companies_table.dart';
import 'package:cinefolk/features/movies/data/data_source/local/tables/spoken_language_table.dart';
import 'package:cinefolk/features/users/data/data_sources/local/daos/users_dao.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

import '../features/users/data/data_sources/local/tables/user_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Users,Movies,MovieDetailsTable,GenresTable, MovieGenresTable,  ProductionCompaniesTable, MovieCompaniesTable,  SpokenLanguagesTable, MovieLanguagesTable, Bookmarks],
  daos: [UserDao,MoviesDao, MovieDetailsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File('${dbFolder.path}/db.sqlite');
    if (Platform.isAndroid || Platform.isIOS) {
      return NativeDatabase(file);
    }

    return NativeDatabase(file);
  });
}