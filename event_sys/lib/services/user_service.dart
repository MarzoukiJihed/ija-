import 'dart:convert';
import 'dart:developer';
import 'dart:typed_data';



import '../models/user.dart';
import 'package:http/http.dart' as http;
import '../utils/constants/api_constants.dart';

class UserService {

  final String baseUrl = 'http://${ApiConstants.baseUrl}/api/v1/users';

  Future<bool> updateUser({
    required String token,
    required String firstName,
    required String lastName,
    required String phone,
    required String address,
    required String gender,
  }) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/user/update/current'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          'firstName': firstName,
          'lastName': lastName,
          'phoneNumber': phone,
          'address' : address,
          'gender': gender,
        }),
      );

      return response.statusCode == 200;

    } catch (e) {
      log("Exception: ${e.toString()}");
      return false;
    }
  }

  Future<List<User>> fetchUsers(String token) async {
    final response = await http.get(
      Uri.parse(baseUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      }
    );
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((user) => User.fromJson(user)).toList();
    } else {
      throw Exception('Failed to load users from API');
    }
  }


  Future<User?> getUserById(int id, String token) async {
    try {
      var url = Uri.parse("$baseUrl/user/id/$id");
      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });

      if (response.statusCode == 200) {
        var userData = json.decode(response.body);
        log("User data: $userData");
        return User.fromJson(userData);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<bool> deleteProfilePicture(String token) async {
    try {
      var url = Uri.parse("$baseUrl/user/delete/profilePicture");
      var response = await http.delete(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future<bool> updateProfilePicture(String token, Uint8List profileImage, String imageName) async {
    try {
      var url = Uri.parse("$baseUrl/user/upload/profilePicture");
      var request = http.MultipartRequest("PATCH", url);
      request.headers["Authorization"] = "Bearer $token"; // JWT Authentication
      request.files.add(http.MultipartFile.fromBytes(
        "profile-picture", // Must match backend param name
        profileImage,
        filename: imageName,
      ));

      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        log("profile picture updated successfully");
        return true;
      } else {
        log("Failed to update profile picture: $responseBody");
        return false;
      }
    } catch (e) {
      return false;
    }
  }
    

  Future<User?> getMyDetails(String token) async {
    try {
      var url = Uri.parse("$baseUrl/me");
      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      });

      log(response.body);
      if (response.statusCode == 200) {
        var userData = json.decode(response.body);
        log("User data: $userData");
        return User.fromJson(userData);
      } else {
        log("Error fetching user details: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      log("Error fetching user details: ${e.toString()}");
      return null;
    }
  }


}


