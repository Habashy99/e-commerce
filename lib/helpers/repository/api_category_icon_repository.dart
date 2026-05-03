import 'package:e_commerce/helpers/providers/api_category_icon_provider.dart';
import 'package:e_commerce/model/category_icons.dart';

class ApiCategoryIconRepository {
  final ApiCategoryIconProvider _apiCategoryIconProvider =
      ApiCategoryIconProvider();
  final CategoryIconMapper _categoryIconMapper = CategoryIconMapper();

  ApiCategoryIconRepository();
  Future<List<CategoryIconModel>?> fetchCategoryIcon() async {
    final json = await _apiCategoryIconProvider.getCategoryIcon();
    if (json == null) {
      return null;
    }
    return _categoryIconMapper.mapFromJson(json);
  }
}

abstract class ICategoryIconsMapper {
  List<CategoryIconModel> mapFromJson(List<Map<String, dynamic>> json);
}

class CategoryIconMapper extends ICategoryIconsMapper {
  @override
  List<CategoryIconModel> mapFromJson(List<dynamic> json) {
    final List<CategoryIconModel> categoryIcons = [];
    for (final item in json) {
      if (item is Map<String, dynamic>) {
        categoryIcons.add(CategoryIconModel.fromJson(item));
      }
    }
    return categoryIcons;
  }
}
