import 'package:dio/dio.dart';

class ApiUserProvider {
  Dio dio = Dio();
  Future<Map<String, dynamic>?> fetchUser() async {
    try {
      Response response = await dio.get(
        "http://10.0.2.2:5001/users/getByEmail",
      );
      return response.data["user"];
    } catch (error) {
      if (error.toString().contains("SocketException")) {
        print(error);
      }
    }
    return null;
  }

  Future<Map<String, dynamic>?> fetchUserById(int id) async {
    try {
      Response response = await dio.get(
        "http://10.0.2.2:5001/users/getByEmail",
      );
      return response.data["user"];
    } catch (error) {
      if (error.toString().contains("SocketException")) {
        print(error);
      }
    }
    return null;
  }
}
