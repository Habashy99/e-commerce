import 'package:e_commerce/helpers/providers/api_product_provider.dart';
import 'package:e_commerce/model/product.dart';

class ApiProductRepository {
  final ApiProductProvider _apiProductProvider = ApiProductProvider();
  final ProductMapper _productMapper = ProductMapper();

  ApiProductRepository();
  Future<List<ProductModel>?> fetchProduct() async {
    final json = await _apiProductProvider.getProduct();
    if (json == null) {
      return null;
    }
    return _productMapper.mapFromJson(json);
  }
}

abstract class IProductMapper {
  List<ProductModel> mapFromJson(List<Map<String, dynamic>> json);
}

class ProductMapper extends IProductMapper {
  @override
  List<ProductModel> mapFromJson(List<dynamic> json) {
    final List<ProductModel> products = [];
    for (final item in json) {
      if (item is Map<String, dynamic>) {
        products.add(ProductModel.fromJson(item));
      }
    }
    return products;
  }
}
