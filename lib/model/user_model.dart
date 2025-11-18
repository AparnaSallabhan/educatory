class UserModel {
  int id;
  String email;
  String? phone;
  String fullname;
  String picture;

  UserModel({
    required this.id,
    required this.email,
    required this.phone,
    required this.fullname,
    required this.picture,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],
      email: json["email"],
      phone: json["phone"],
      fullname: json["fullname"],
      picture: json["picture"] ?? "",
    );
  }
}
