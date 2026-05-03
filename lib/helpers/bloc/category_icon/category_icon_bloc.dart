import 'package:e_commerce/helpers/bloc/category_icon/category_icon_event.dart';
import 'package:e_commerce/helpers/bloc/category_icon/category_icon_state.dart';
import 'package:e_commerce/helpers/repository/api_category_icon_repository.dart';
import 'package:e_commerce/model/category_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryIconBloc extends Bloc<CategoryIconEvent, CategoryIconState> {
  CategoryIconBloc() : super(CategoryIconInit()) {
    final ApiCategoryIconRepository apiCategoryIconRepository =
        ApiCategoryIconRepository();
    on((event, emit) async {
      if (event is GetCategoryIcon) {
        try {
          emit(CategoryIconLoading());
          final List<CategoryIconModel>? categoryIcon =
              await apiCategoryIconRepository.fetchCategoryIcon();
          if (categoryIcon != null) {
            emit(CategoryIconLoaded(categoryIcon: categoryIcon));
          }
        } catch (error) {
          print(error);
        }
      }
    });
  }
}
