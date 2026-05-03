import 'package:e_commerce/helpers/bloc/bottom_navigation_bar/bottom_navigation_bar_bloc.dart';
import 'package:e_commerce/helpers/bloc/category_icon/category_icon_state.dart';
import 'package:e_commerce/helpers/bloc/product/product_bloc.dart';
import 'package:e_commerce/helpers/bloc/product/product_state.dart';
import 'package:e_commerce/helpers/controllers/category_icon_controller.dart';
import 'package:e_commerce/helpers/controllers/product_controller.dart';
import 'package:e_commerce/model/category_icons.dart';
import 'package:e_commerce/model/product.dart';
import 'package:e_commerce/pages/product.dart';
import 'package:e_commerce/pages/product_details.dart';
import 'package:e_commerce/pages/profile.dart';
import 'package:e_commerce/widgets/customText.dart';
import 'package:e_commerce/widgets/searchTextFormField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final ProductController _productController = ProductController();
  final CategoryIconController _categoryIconController =
      CategoryIconController();
  @override
  void initState() {
    _productController.getProduct();
    _categoryIconController.getCategoryIcon();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(top: 100, left: 20, right: 20),
          child: Column(
            children: [
              SearchTextFormField(),
              SizedBox(height: 30),
              CustomText(text: "Category"),
              SizedBox(height: 20),
              BlocBuilder(
                bloc: _categoryIconController.categoryIconBloc,
                builder: (context, state) {
                  if (state is CategoryIconInit) {
                    return const Text("Initial State");
                  }
                  if (state is CategoryIconLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is CategoryIconLoaded) {
                    return SizedBox(
                      height: 100,
                      child: ListView.separated(
                        separatorBuilder:
                            (context, index) => SizedBox(width: 20),
                        itemCount: state.categoryIcon.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          CategoryIconModel categoryIcoModel =
                              state.categoryIcon[index];
                          return Column(
                            children: [
                              GestureDetector(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  height: 60,
                                  width: 60,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Image.asset(categoryIcoModel.image),
                                  ),
                                ),
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => Product(),
                                    ),
                                  );
                                },
                              ),
                              SizedBox(height: 20),
                              CustomText(text: categoryIcoModel.name),
                            ],
                          );
                        },
                      ),
                    );
                  }
                  return Center(child: Text("here i am"));
                },
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(text: "Best Selling", fontsize: 14),
                  CustomText(text: "See all", fontsize: 16),
                ],
              ),
              SizedBox(height: 30),
              // ListViewProduct(),
              BlocBuilder<ProductBloc, ProductState>(
                bloc: _productController.productBloc,
                builder: (context, state) {
                  if (state is ProductInit) {
                    return const Text("Initial State");
                  }
                  if (state is ProductLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is ProductLoaded) {
                    return SizedBox(
                      height: 350,
                      child: ListView.separated(
                        separatorBuilder:
                            (context, index) => SizedBox(width: 20),
                        itemCount: state.product.length,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          ProductModel productModel = state.product[index];
                          return GestureDetector(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * .4,
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 220,
                                    width:
                                        MediaQuery.of(context).size.width * .4,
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
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => ProductDetails(),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    );
                  }
                  return Center(child: Text("here i am"));
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar:
          BlocBuilder<BottomNavigationBarBloc, BottomNavigationBarState>(
            builder: (context, state) {
              return BottomNavigationBar(
                items: [
                  BottomNavigationBarItem(
                    activeIcon: Padding(
                      padding: const EdgeInsets.only(top: 25),
                      child: Text("Explore"),
                    ),
                    label: "",
                    icon: Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Image.asset(
                        "assets/images/Icon_Explore.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  BottomNavigationBarItem(
                    activeIcon: Padding(
                      padding: const EdgeInsets.only(top: 25),
                      child: Text("Cart"),
                    ),
                    label: "",
                    icon: Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Image.asset(
                        "assets/images/Icon_Cart.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  BottomNavigationBarItem(
                    activeIcon: Padding(
                      padding: const EdgeInsets.only(top: 25),
                      child: Text("Profile"),
                    ),
                    label: "",
                    icon: Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Image.asset(
                        "assets/images/Icon_User.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
                currentIndex: state.index,
                onTap: (index) {
                  context.read<BottomNavigationBarBloc>().add(
                    BottomNavigationBarChange(currentIndex: index),
                  );
                  if (index == 2) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (ctx) => Profile()),
                    );
                  }
                },
              );
            },
          ),
    );
  }
}
