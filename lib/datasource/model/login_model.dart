class User {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String nid;
  final bool isVerified;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.nid,
    required this.isVerified,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      nid: json['NID'],
      isVerified: json['is_verified'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "phone": phone,
      "NID": nid,
      "is_verified": isVerified,
    };
  }
}

class UserResponse {
  final String message;
  final User user;
  final String token;

  UserResponse({
    required this.message,
    required this.user,
    required this.token,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      message: json["message"],
      user: User.fromJson(json["user"]),
      token: json["token"],
    );
  }

  Map<String, dynamic> toJson() {
    return {"message": message, "user": user.toJson(), "token": token};
  }
}
