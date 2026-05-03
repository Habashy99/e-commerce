import 'package:e_commerce/helpers/bloc/product/product_bloc.dart';
import 'package:e_commerce/helpers/bloc/product/product_event.dart';

abstract interface class IProduct {
  void getProduct();
}

class ProductController implements IProduct {
  final ProductBloc _productBloc = ProductBloc();
  get productBloc => _productBloc;
  @override
  void getProduct() {
    _productBloc.add(GetProduct());
  }
}
