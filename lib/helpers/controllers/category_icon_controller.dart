import 'package:e_commerce/helpers/bloc/category_icon/category_icon_bloc.dart';
import 'package:e_commerce/helpers/bloc/category_icon/category_icon_event.dart';

abstract interface class ICategoryIcon {
  void getCategoryIcon();
}

class CategoryIconController implements ICategoryIcon {
  final CategoryIconBloc _categoryIconBloc = CategoryIconBloc();
  get categoryIconBloc => _categoryIconBloc;
  @override
  void getCategoryIcon() {
    _categoryIconBloc.add(GetCategoryIcon());
  }
}
