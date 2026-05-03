import 'dart:convert';

import 'package:e_commerce/model/category_icons.dart';
import 'package:e_commerce/widgets/customText.dart';
import 'package:flutter/material.dart';

class ListViewCategory extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // response from server -> string
    final response = json.encode([
      {"name": "Men", "image": "assets/images/Icon_MensShoe.png"},
      {"name": "Women", "image": "assets/images/Women.png"},
      {"name": "Devices", "image": "assets/images/Devices.png"},
      {"name": "Gadgets", "image": "assets/images/Gadgets.png"},
      {"name": "Games", "image": "assets/images/Gaming.png"},
    ]);
    // decode the string to json
    final data = json.decode(response);
    // parse json to list of CategoryIcons
    final List<CategoryIconModel> categories = [];
    for (final item in data) {
      categories.add(CategoryIconModel.fromJson(item));
    }
    // parse string from list of CategoryIcons
    final map = [];
    for (CategoryIconModel category in categories) {
      // encode the json to string
      map.add(category.toJson());
    }
    final toServer = json.encode(map);
    print(toServer);

    return SizedBox(
      height: 100,
      child: ListView.separated(
        separatorBuilder: (context, index) => SizedBox(width: 20),
        itemCount: categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                ),
                height: 60,
                width: 60,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(categories[index].image),
                ),
              ),
              SizedBox(height: 20),
              CustomText(text: categories[index].name),
            ],
          );
        },
      ),
    );
  }
}
