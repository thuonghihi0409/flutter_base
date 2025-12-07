class LoginResponseModel {
  final String accessToken;
  final String refreshToken;
  final String role;
  final bool isTfaEnabled;

  const LoginResponseModel({
    required this.accessToken,
    required this.refreshToken,
    required this.role,
    required this.isTfaEnabled,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      accessToken: json['access_token'] ?? '',
      refreshToken: json['refresh_token'] ?? '',
      role: json['role'] ?? '',
      isTfaEnabled: json['isTfaEnabled'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'role': role,
      'isTfaEnabled': isTfaEnabled,
    };
  }
}
