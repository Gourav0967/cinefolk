import 'package:cinefolk/features/movies/data/data_source/local/daos/book_marks_dao.dart';
import 'package:cinefolk/features/movies/domain/repositories/book_mark_repository.dart';

class BookMarkRepositoryImpl extends BookMarkRepository {
  final BookMarksDao _bookMarksDao;
   BookMarkRepositoryImpl(this._bookMarksDao);
  @override
  Future<void> toggleBookMark(int movieId, bool isBookmarked,int userId) async{
    print("bookmarked ${isBookmarked}");
    if(isBookmarked){
      await _bookMarksDao.addBookmark(movieId,userId);
    }else{
      await _bookMarksDao.removeBookmark(movieId,userId);
    }
  }

  @override
  Stream<bool> isBookmarked(int movieId, int userId) {
    return  _bookMarksDao.isBookmarked(movieId,userId);
  }
}