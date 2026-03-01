import 'dart:convert';
import 'dart:developer';

import 'package:event_sys/models/user.dart';

import '../utils/constants/api_constants.dart';
import 'package:http/http.dart' as http;

class FollowService{
  final String baseUrl = "http://${ApiConstants.baseUrl}/api/v1/follow";

  Future<void> followUser(String token, int userId) async {
    try {
      var url = Uri.parse("$baseUrl/$userId");
      var response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );
      if (response.statusCode == 200) {
        log("Followed user successfully: ${response.body}");
      } else {
        log("Error following user: ${response.statusCode}");
        throw Exception("Failed to follow user");
      }
    } catch (e) {
      log("Exception: ${e.toString()}");
      rethrow;
    }
  }

  Future<void> unfollowUser(String token, int userId) async {
    try {
      var url = Uri.parse("$baseUrl/$userId");
      var response = await http.delete(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );
      if (response.statusCode == 200) {
        log("Unfollowed user successfully: ${response.body}");
      } else {
        log("Error unfollowing user: ${response.statusCode}");
        throw Exception("Failed to unfollow user");
      }
    } catch (e) {
      log("Exception: ${e.toString()}");
      rethrow;
    }
  }

  Future<bool> isFollowing(String token, int userId, int otherUserId) async {
    try {
      var url = Uri.parse("$baseUrl/isFollowing/$userId?followerId=$otherUserId");

      var response = await http.get(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        log("Checked following status successfully: ${response.body}");
        return json.decode(response.body) as bool;
      } else {
        log("Error checking following status: ${response.statusCode}");
        throw Exception("Failed to check following status");
      }
    } catch (e) {
      log("Exception: ${e.toString()}");
      rethrow;
    }
  }

  Future<List<User>> getFollowers(String token, int userId) async {
    try {
      var url = Uri.parse("$baseUrl/followers/$userId");
      var response = await http.get(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );
      if (response.statusCode == 200) {
        List jsonData = json.decode(response.body);
        log("Fetched followers successfully: ${response.body}");
        return jsonData.map((user) => User.fromJson(user)).toList();
      } else {
        log("Error fetching followers: ${response.statusCode}");
        throw Exception("Failed to fetch followers");
      }
    } catch (e) {
      log("Exception: ${e.toString()}");
      return [];
    }
  }

  Future<List<User>> getFollowing(String token, int userId) async {
    try {
      var url = Uri.parse("$baseUrl/following/$userId");
      var response = await http.get(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );
      if (response.statusCode == 200) {
        List jsonData = json.decode(response.body);
        log("Fetched following successfully: ${response.body}");
        return jsonData.map((user) => User.fromJson(user)).toList();
      } else {
        log("Error fetching following: ${response.statusCode}");
        throw Exception("Failed to fetch following");
      }
    } catch (e) {
      log("Exception: ${e.toString()}");
      return [];
    }
  }
}