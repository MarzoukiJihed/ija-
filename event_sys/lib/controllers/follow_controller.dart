import 'dart:developer';

import 'package:event_sys/models/user.dart';
import 'package:event_sys/services/follow_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import 'user_controller.dart';

class FollowController extends GetxController {
  final FollowService followService = FollowService();
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  RxMap<int, bool> isFollowingMap = <int, bool>{}.obs;
  RxMap<int, bool> isFollowingMeMap = <int, bool>{}.obs;

  RxBool isLoading = false.obs;

  RxList<User> followers = <User>[].obs;
  RxList<User> following = <User>[].obs;

  Future<void> getFollowers(int? userId) async {
    if (userId == null) return;
    try {
      isLoading.value = true;
      String token = await storage.read(key: 'jwt_token') ?? '';
      followers.value = await followService.getFollowers(token, userId);
    } catch (e) {
      log("Error fetching followers: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getFollowing(int? userId) async {
    if (userId == null) return;
    try {
      isLoading.value = true;
      String token = await storage.read(key: 'jwt_token') ?? '';
      following.value = await followService.getFollowing(token, userId);
    } catch (e) {
      log("Error fetching following: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> followUser(int? userId) async {
    if (userId == null) return;
    try {
      isLoading.value = true;
      String token = await storage.read(key: 'jwt_token') ?? '';
      await followService.followUser(token, userId);
      isFollowingMap[userId] = true;
      following.add(following.firstWhere((user) => user.id == userId));
    } catch (e) {
      log("Error following user: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> unfollowUser(int? userId) async {
    if (userId == null) return;
    try {
      isLoading.value = true;
      String token = await storage.read(key: 'jwt_token') ?? '';
      await followService.unfollowUser(token, userId);
      isFollowingMap[userId] = false;
      following.removeWhere((user) => user.id == userId);
    } catch (e) {
      log("Error unfollowing user: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> checkFollowRelationShip(int? userId) async {
    if (userId == null) return;
    try {
      isLoading.value = true;
      String token = await storage.read(key: 'jwt_token') ?? '';
      int currentUserId =  Get.find<UserController>().me.value?.id ?? 0;
      
      final isFollowing = await followService.isFollowing(token, userId, currentUserId);
      isFollowingMap[userId] = isFollowing;

      final isFollowingMe = await followService.isFollowing(token, currentUserId, userId);
      isFollowingMeMap[userId] = isFollowingMe;
    } catch (e) {
      log("Error checking follow relationship: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleFollow(int userId) async {
    try {
      isLoading.value = true;
      String token = await storage.read(key: 'jwt_token') ?? '';
      
      if (isFollowingMap[userId] ?? false) {
        await followService.unfollowUser(token, userId);
        isFollowingMap[userId] = false;
        following.removeWhere((user) => user.id == userId);
      } else {
        await followService.followUser(token, userId);
        
        isFollowingMap[userId] = true;
        final userToAdd = following.firstWhere((user) => user.id == userId);
        following.add(userToAdd);
      }
    } on Exception catch (e) {
      log("Error toggling follow: $e");
    } finally {
      isLoading.value = false;
    }
  }
}