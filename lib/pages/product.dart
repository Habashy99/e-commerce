import 'package:e_commerce/helpers/bloc/product/product_bloc.dart';
import 'package:e_commerce/helpers/bloc/product/product_state.dart';
import 'package:e_commerce/helpers/controllers/product_controller.dart';
import 'package:e_commerce/model/product.dart';
import 'package:e_commerce/widgets/customText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Product extends StatefulWidget {
  const Product({super.key});

  @override
  State<Product> createState() => _ProductState();
}

class _ProductState extends State<Product> {
  final ProductController _productController = ProductController();
  @override
  void initState() {
    _productController.getProduct();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Men"),
        backgroundColor: Colors.white,
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        bloc: _productController.productBloc,
        builder: (context, state) {
          if (state is ProductInit) {
            return const Text("Initial State");
          }
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is ProductLoaded) {
            return GridView.builder(
              itemCount: state.product.length,
              itemBuilder: (context, index) {
                ProductModel productModel = state.product[index];
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * .4,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 220,
                          width: MediaQuery.of(context).size.width * .4,
                          child: Image.asset(
                            productModel.image.toString(),
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(height: 20),
                        CustomText(
                          text: productModel.name.toString(),
                          fontsize: 22,
                          alignment: Alignment.bottomLeft,
                        ),
                        SizedBox(height: 10),
                        CustomText(
                          text: productModel.title.toString(),
                          alignment: Alignment.bottomLeft,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 20),
                        CustomText(
                          text: "\$ ${productModel.price.toString()}",
                          alignment: Alignment.bottomLeft,
                          color: Color.fromRGBO(0, 197, 105, 1),
                        ),
                      ],
                    ),
                  ),
                );
              },
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.5,
              ),
            );
          }
          return Center(child: Text("here i am"));
        },
      ),
    );
  }
}
