class UserModel {
  String id;
  String name;
  String image;
  String email;
  String password;
  UserModel({
    required this.id,
    required this.name,
    required this.image,
    required this.email,
    required this.password,
  });
  factory UserModel.formJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"].toString(),
      name: json["name"],
      image: json["image"],
      email: json["email"],
      password: json["password"],
    );
  }
  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "image": image,
    "email": email,
    "password": password,
  };
}
