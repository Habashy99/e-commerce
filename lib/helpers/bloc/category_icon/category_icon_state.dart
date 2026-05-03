import 'package:e_commerce/model/category_icons.dart';
import 'package:equatable/equatable.dart';

class CategoryIconState extends Equatable {
  const CategoryIconState();
  @override
  List<Object?> get props => throw UnimplementedError();
}

class CategoryIconInit extends CategoryIconState {}

class CategoryIconLoading extends CategoryIconState {}

class CategoryIconLoaded extends CategoryIconState {
  final List<CategoryIconModel> categoryIcon;
  const CategoryIconLoaded({required this.categoryIcon});
}
