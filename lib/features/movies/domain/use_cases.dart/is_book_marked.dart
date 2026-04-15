import 'package:cinefolk/features/movies/data/repositories/book_mark_repository_impl.dart';

class IsBookMarked {
  final BookMarkRepositoryImpl _bookMarkRepositoryImpl;
  const IsBookMarked(this._bookMarkRepositoryImpl);
  Stream<bool> call(int movieId,int userId){
    return _bookMarkRepositoryImpl.isBookmarked(movieId, userId);
  }
}