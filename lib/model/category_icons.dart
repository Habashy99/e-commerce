class CategoryIconModel {
  String name;
  String image;
  CategoryIconModel({required this.name, required this.image});

  factory CategoryIconModel.fromJson(Map<String, dynamic> json) {
    return CategoryIconModel(name: json["name"], image: json["image"]);
  }

  Map<String, dynamic> toJson() => {"name": name, "image": image};
}
