class ProductModel {
  int id;
  String name;
  String title;
  String image;
  String description;
  String color;
  String sized;
  int price;
  ProductModel({
    required this.id,
    required this.name,
    required this.title,
    required this.image,
    required this.description,
    required this.color,
    required this.sized,
    required this.price,
  });
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"],
      name: json["name"],
      title: json["title"],
      image: json["image"],
      description: json["description"],
      color: json["color"],
      sized: json["sized"],
      price: json["price"],
    );
  }
  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "title": title,
    "image": image,
    "description": description,
    "color": color,
    "sized": sized,
    "price": price,
  };
}
