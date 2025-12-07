class RegisterRequest {
  final String fullName;
  final String email;
  final String password;
  final String confirmPassword;
  final String? phoneNumber;
  final String? dateOfBirth;
  final String? gender;
  final String? address;

  const RegisterRequest({
    required this.fullName,
    required this.email,
    required this.password,
    required this.confirmPassword,
    this.phoneNumber,
    this.dateOfBirth,
    this.gender,
    this.address,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'fullName': fullName,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
    };

    // Only include optional fields if they are not null
    if (phoneNumber != null) data['phoneNumber'] = phoneNumber;
    if (dateOfBirth != null) data['dateOfBirth'] = dateOfBirth;
    if (gender != null) data['gender'] = gender;
    if (address != null) data['address'] = address;

    return data;
  }

  @override
  String toString() {
    return 'RegisterRequest(fullName: $fullName, email: $email)';
  }
}
