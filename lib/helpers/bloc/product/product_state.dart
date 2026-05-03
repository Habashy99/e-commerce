import 'package:e_commerce/model/product.dart';
import 'package:equatable/equatable.dart';

class ProductState extends Equatable {
  const ProductState();
  @override
  List<Object?> get props => throw UnimplementedError();
}

class ProductInit extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<ProductModel> product;
  const ProductLoaded({required this.product});
}
