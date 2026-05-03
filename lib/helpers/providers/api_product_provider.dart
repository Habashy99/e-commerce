import 'package:dio/dio.dart';

class ApiProductProvider {
  Dio dio = Dio();
  Future<List<dynamic>?> getProduct() async {
    try {
      Response response = await dio.get("http://10.0.2.2:5001/product/");
      List<dynamic> value = response.data["products"];
      return value;
    } catch (error) {
      if (error.toString().contains("SocketException")) {
        print(error);
      }
    }
    return null;
  }
}
