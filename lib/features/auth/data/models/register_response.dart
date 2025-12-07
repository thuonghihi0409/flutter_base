class RegisterResponse {
  final bool success;
  final String message;
  final String? userId;
  final String? email;
  final bool requiresOtpVerification;

  const RegisterResponse({
    required this.success,
    required this.message,
    this.userId,
    this.email,
    this.requiresOtpVerification = false,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      userId: json['userId'],
      email: json['email'],
      requiresOtpVerification: json['requiresOtpVerification'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'userId': userId,
      'email': email,
      'requiresOtpVerification': requiresOtpVerification,
    };
  }

  @override
  String toString() {
    return 'RegisterResponse(success: $success, message: $message, userId: $userId)';
  }
}
