class User {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phoneNumber;
  final String gender;
  final String address;
  final String? profilePicture;
  final List<String> roles;
  /*final String password;
  final String dateOfBirth;
  final String bio;
  final String location;
  final String interests;
  final String role;
  final String createdAt;
  final String updatedAt;*/
  

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.gender,
    this.profilePicture,
    required this.roles,
    /*required this.password,
    required this.dateOfBirth,
    required this.bio,
    required this.location,
    required this.interests,
    required this.role,
    required this.createdAt,
    required this.updatedAt,*/
  });

  // Convert JSON to User object
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      address: json['address'] ?? '',
      gender: json['gender'] ?? '',
      profilePicture: json['profilePicture'] ?? '',
      roles: List<String>.from(json['roles'] ?? []),
      /*password: json['password'] as String,
      dateOfBirth: json['birthDate'] ?? '',
      bio: json['bio'] as String,
      location: json['location'] as String,
      interests: json['interests'] as String,
      role: json['role'] as String,
      createdAt: json['createdAt'] as String,
      updatedAt: json['updatedAt'] as String,*/
    );
  }
}