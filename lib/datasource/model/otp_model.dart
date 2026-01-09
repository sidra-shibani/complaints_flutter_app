class ActivationResponse {
  final String message;

  ActivationResponse({required this.message});

  factory ActivationResponse.fromJson(Map<String, dynamic> json) {
    return ActivationResponse(message: json['message'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'message': message};
  }
}
