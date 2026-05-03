import 'package:equatable/equatable.dart';

abstract class CategoryIconEvent extends Equatable {
  const CategoryIconEvent();
  @override
  List<Object> get props => [];
}

class GetCategoryIcon extends CategoryIconEvent {}
