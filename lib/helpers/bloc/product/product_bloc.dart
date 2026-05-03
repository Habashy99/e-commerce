import 'package:e_commerce/helpers/bloc/product/product_event.dart';
import 'package:e_commerce/helpers/bloc/product/product_state.dart';
import 'package:e_commerce/helpers/repository/api_product_repository.dart';
import 'package:e_commerce/model/product.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc() : super(ProductInit()) {
    final ApiProductRepository apiProductRepository = ApiProductRepository();
    on((event, emit) async {
      if (event is GetProduct) {
        try {
          emit(ProductLoading());
          final List<ProductModel>? product =
              await apiProductRepository.fetchProduct();
          if (product != null) {
            emit(ProductLoaded(product: product));
          }
        } catch (error) {
          print(error);
        }
      }
    });
  }
}
