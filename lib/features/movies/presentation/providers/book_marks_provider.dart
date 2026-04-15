import 'package:cinefolk/database/database_providers.dart';
import 'package:cinefolk/features/movies/data/repositories/book_mark_repository_impl.dart';
import 'package:cinefolk/features/movies/domain/use_cases.dart/toggle_book_mark.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final bookMarkRepoImpl = Provider((ref){
  
  return BookMarkRepositoryImpl(ref.read(bookMarksDaoProvider));
});

final toggleBookMarkProvider = Provider((ref){
  return ToggleBookMark(ref.read(bookMarkRepoImpl));
});

final isBookmarkedProvider =
    StreamProvider.family<bool, BookmarkParams>((ref, params) {
  return ref.read(bookMarkRepoImpl)
      .isBookmarked(params.movieId, params.userId);
});
class BookmarkParams {
  final int movieId;
  final int userId;

  const BookmarkParams({
    required this.movieId,
    required this.userId,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BookmarkParams &&
          runtimeType == other.runtimeType &&
          movieId == other.movieId &&
          userId == other.userId;

  @override
  int get hashCode => movieId.hashCode ^ userId.hashCode;
}