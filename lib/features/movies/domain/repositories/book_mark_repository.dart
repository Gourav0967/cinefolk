abstract class BookMarkRepository {
  Future<void> toggleBookMark(int movieId, bool isBookmarked,int userId);
  Stream<bool> isBookmarked(int movieId,int userId);
}