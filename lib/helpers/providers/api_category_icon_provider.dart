import 'package:dio/dio.dart';

class ApiCategoryIconProvider {
  Dio dio = Dio();
  Future<List<dynamic>?> getCategoryIcon() async {
    try {
      Response response = await dio.get("http://10.0.2.2:5001/categoryIcons/");
      List<dynamic> value = response.data["categoryIcons"];
      return value;
    } catch (error) {
      if (error.toString().contains("SocketException")) {
        print(error);
      }
    }
    return null;
  }
}
