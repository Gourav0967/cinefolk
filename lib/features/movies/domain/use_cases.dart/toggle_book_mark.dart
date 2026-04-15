import 'package:cinefolk/features/movies/data/repositories/book_mark_repository_impl.dart';

class ToggleBookMark {
  final BookMarkRepositoryImpl _bookMarkRepositoryImpl;
  ToggleBookMark(this._bookMarkRepositoryImpl);

  Future<void> call(int movieId, bool isBookmarked,int userID){
    return _bookMarkRepositoryImpl.toggleBookMark(movieId, isBookmarked, userID);
  }
}