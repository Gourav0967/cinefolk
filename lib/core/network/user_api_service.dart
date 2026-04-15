import 'package:cinefolk/core/network/users_dio_client.dart';

class UserApiService {
  final UsersDioClinet _dioClient;
  const UserApiService(this._dioClient);

  Future<Map<String,dynamic>> getUsersPaged(int pageNo) async{
     final response = await _dioClient.dio.get(
    "/users",
    queryParameters: {"page": pageNo},
  );

  if (response.statusCode == 200) {
    return response.data;
  } else {
    throw Exception("Failed to fetch users");
  }
  }

  Future<Map<String,dynamic>> addUser(String name, String job) async{
     final response = await _dioClient.dio.post(
    "/users",
   data: {
    'name':name,
    'job':job
   }
  );

  if (response.statusCode == 200 || response.statusCode == 201) {
    return response.data;
  } else {
    throw Exception(response.data);
  }
  }
}