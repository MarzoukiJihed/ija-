class UserModel {
  int? id;
  String firstName;
  String lastName;
  String email;
  String? password; // Make it nullable

  UserModel({
    int? id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.password, // Optional now
  });

  // Convert to Map (Exclude password when needed)
  Map<String, dynamic> toMap({bool includePassword = true}) {
    final data = {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
    };

    if (includePassword && password != null) {
      data['password'] = password!;
    }

    return data;
  }

  // Factory constructor to create an instance from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      password: json['password'], // It will be null if not provided
    );
  }
}
