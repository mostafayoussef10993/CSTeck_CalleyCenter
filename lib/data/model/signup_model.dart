class SignUpModel {
  final String id; // 🆕
  final String name;
  final String email;
  final String password;
  final String mobile;

  SignUpModel({
    this.id = "", // 🆕
    required this.name,
    required this.email,
    required this.password,
    required this.mobile,
  });

  Map<String, dynamic> toJson() {
    return {
      "username": name, // ✅ API بيطلب username مش name
      "email": email,
      "password": password,
      "mobile": mobile,
    };
  }

  factory SignUpModel.fromJson(Map<String, dynamic> json) {
    return SignUpModel(
      id: json["_id"] ?? "", // 🆕 ناخد الـ id من الـ response
      name: json["username"] ?? "",
      email: json["email"] ?? "",
      password: json["password"] ?? "",
      mobile: json["mobile"] ?? "",
    );
  }
}
