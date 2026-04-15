import 'package:cinefolk/core/network/user_api_service.dart';
import 'package:cinefolk/features/users/data/models/user_model.dart';

class UsersRemoteDataSource  {
  final UserApiService _apiService;
  const UsersRemoteDataSource(this._apiService);

  Future<(UserModel, int totalPages)> fetchUsers(int page) async {
    final response = await _apiService
    .getUsersPaged(page);
 
    final users = UserModel.fromJson(response);

    final totalPages = users.totalPages;

    return (users, totalPages);
  }
  Future<Map<String,dynamic>> addUser(String name, String job)async{
    return _apiService.addUser(name, job);
  }
}