import 'package:cinefolk/database/app_database.dart';
import 'package:drift/drift.dart';

part 'book_marks_dao.g.dart';

@DriftAccessor(tables: [Bookmark])
class BookMarksDao extends DatabaseAccessor<AppDatabase> with _$BookMarksDaoMixin {

  BookMarksDao(super.db);
  Future<void> addBookmark(int movieId, int userId) async {
    await into(db.bookmarks).insert(
      BookmarksCompanion.insert(
        movieId: movieId,
        userId: userId,
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }
Future<void> removeBookmark(int movieId, int userId) async {
    await (delete(db.bookmarks)
          ..where((tbl) =>
              tbl.movieId.equals(movieId) &
              tbl.userId.equals(userId)))
        .go();
  }

   Stream<bool> isBookmarked(int movieId, int userId) {
    // print("Movie ${movieId}, $userId");
  return (select(db.bookmarks)
        ..where((tbl) =>
           ( tbl.movieId.equals(movieId)) &
           ( tbl.userId.equals(userId))))
      .watch()
      .map((list) => list.isNotEmpty);
}
  Stream<List<int>> watchBookmarkedMovieIds(int userId) {
    return (select(db.bookmarks)
          ..where((tbl) => tbl.userId.equals(userId)))
        .watch()
        .map((rows) => rows.map((e) => e.movieId).toList());
  }
}