class RegisterResponse {
  final String message;
  final RegisterUser user;
  final String token;

  RegisterResponse({
    required this.message,
    required this.user,
    required this.token,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      message: json['message'] ?? '',
      user: RegisterUser.fromJson(json['user']),
      token: json['token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {"message": message, "user": user.toJson(), "token": token};
  }
}

class RegisterUser {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String nid;
  final String password;
  final String passwordConfirmation;

  RegisterUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.nid,
    required this.password,
    required this.passwordConfirmation,
  });

  factory RegisterUser.fromJson(Map<String, dynamic> json) {
    return RegisterUser(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      nid: json["NID"] ?? "",
      password: json["password"] ?? "",
      passwordConfirmation: json["password_confirmation"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "phone": phone,
      "NID": nid,
      "password": password,
      "password_confirmation": passwordConfirmation,
    };
  }
}
