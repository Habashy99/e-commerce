import 'package:e_commerce/helpers/bloc/product/product_bloc.dart';
import 'package:e_commerce/helpers/bloc/product/product_state.dart';
import 'package:e_commerce/helpers/controllers/product_controller.dart';
import 'package:e_commerce/model/product.dart';
import 'package:e_commerce/widgets/customButton.dart';
import 'package:e_commerce/widgets/customText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  final ProductController _productController = ProductController();
  @override
  void initState() {
    _productController.getProduct();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            ProductModel productModel = state.product[0];
            String hexColor = "#${productModel.color}";
            Color productColor = Color(
              int.parse(hexColor.substring(1, 7), radix: 16) + 0xFF000000,
            );
            return Column(
              children: [
                Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: 270,
                      child: Image.asset(productModel.image, fit: BoxFit.fill),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16),
                      child: Row(
                        children: [
                          GestureDetector(
                            child: Icon(Icons.arrow_back_ios),
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          Spacer(flex: 1),
                          GestureDetector(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: Colors.grey),
                                color: Colors.white,
                              ),
                              width: 40,
                              height: 40,
                              child: Icon(Icons.star_border_outlined),
                            ),
                            onTap: () {
                              Navigator.of(context).pop();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      padding: EdgeInsets.all(18),
                      child: Column(
                        children: [
                          CustomText(text: productModel.name, fontsize: 26),
                          SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                padding: EdgeInsets.all(16),
                                width: MediaQuery.of(context).size.width * .4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: Colors.grey),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    CustomText(text: 'Size'),
                                    CustomText(text: productModel.sized),
                                  ],
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.all(16),
                                width: MediaQuery.of(context).size.width * .44,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: Colors.grey),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    CustomText(text: 'Color'),
                                    Container(
                                      width: 30,
                                      height: 20,
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                        borderRadius: BorderRadius.circular(20),
                                        color: productColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          CustomText(text: 'Details', fontsize: 18),
                          SizedBox(height: 20),
                          CustomText(
                            text: productModel.description,
                            fontsize: 18,
                            height: 2.5,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          CustomText(
                            text: "PRICE",
                            fontsize: 18,
                            color: Colors.grey,
                          ),
                          CustomText(
                            text: ' \$${productModel.price}',
                            color: Color.fromRGBO(0, 197, 105, 1),
                            fontsize: 22,
                          ),
                        ],
                      ),
                      Container(
                        padding: EdgeInsets.all(20),
                        width: 180,
                        height: 100,
                        child: CustomButton(onPress: () {}, text: 'Add'),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }
          return Center(child: Text("here i am"));
        },
      ),
    );
  }
}
