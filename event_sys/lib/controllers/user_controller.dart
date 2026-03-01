import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:event_sys/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../models/user.dart';
import '../utils/helpers/helper_functions.dart';

class UserController extends GetxController {

  UserService userService = UserService();
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  // fields
  var firstName = ''.obs;
  var lastName = ''.obs;
  var email = ''.obs;
  var phoneNumber = ''.obs;
  var gender = ''.obs;
  var data = <String>[].obs;
  var address = ''.obs;


  var users = <User>[].obs;
  var filteredUsers = <User>[].obs;
  var user = Rxn<User>();
  var me = Rxn<User>();
  var userImage = Rxn<Uint8List>();
  var userImageName = Rxn<String>();

  RxBool isLoading = true.obs;

  Future<void> getUsers() async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    try {
      users.value = await userService.fetchUsers(token);
    } catch (e) {
      log(e.toString());
    }
  }


  void filterUsers(String query) {
    if (query.isEmpty) {
      filteredUsers.value = users;
    } else {
      filteredUsers.value = users.where((user) {
        final nameLower = ("${user.firstName} ${user.lastName}").toLowerCase();
        final searchLower = query.toLowerCase();
        return nameLower.contains(searchLower);
      }).toList()..sort((a, b) => "${a.firstName} ${a.lastName}".toLowerCase().compareTo("${b.firstName} ${b.lastName}".toLowerCase()));
    }
  }

  Future<void> getUser(int organizerId) async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    try {
      isLoading.value = true;
      user.value = (await userService.getUserById(organizerId, token));
      if (!users.contains(user.value)) users.add(user.value!);
      isLoading.value = false;
    } catch (e) {
      log("Error fetching event: $e");
    }
  }

  User? getCachedUser(int id) {
    return users.firstWhere((user) => user.id == id);
  }

  Future<void> getMyDetails() async {
    try {
      String token = await storage.read(key: 'jwt_token') ?? '';
      isLoading.value = true;
      me.value = (await userService.getMyDetails(token));
      gender.value = me.value?.gender ?? '';
      isLoading.value = false;
    } catch (e) {
      log("Error fetching event: $e");
    }
  }

  Future<void> updateUser() async {
    try {
      String token = await storage.read(key: 'jwt_token') ?? '';

      isLoading.value = true;
      bool isUpdated = await userService.updateUser(
        token: token,
        firstName: firstName.value,
        lastName: lastName.value,
        phone: phoneNumber.value,
        address: address.value,
        gender: gender.value,
      );

      isLoading.value = false;
      if (isUpdated) {
        await getMyDetails();
        Get.snackbar(
          "Success",
          "User details updated successfully",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      }

    } catch (e) {
      EHelperFunctions.showSnackBar("Failed to update user");
    }
  }

  Future<void> pickProfilePicture(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: source);

    if (pickedFile == null) {
      log("No image selected");
      return;
    }

    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: pickedFile.path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Edit Photo',
          toolbarColor: Colors.blue,
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: false,
        ),
        IOSUiSettings(minimumAspectRatio: 1.0),
      ],
    );

    if (croppedFile == null) {
      // Prevent "Reply already submitted" error if cropping is canceled
      log("Image cropping canceled");
      return;
    }

    Uint8List imageBytes = await File(croppedFile.path).readAsBytes();
    userImage.value = imageBytes;
    userImageName.value = pickedFile.name;
    updateProfilPicture();
  }

  Future<void> deleteProfilePicture() async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    bool isDeleted = await userService.deleteProfilePicture(token);

    if (isDeleted) {
      update();
    } else {
      return;
    }
    update();
  }

  Future<void> updateProfilPicture() async {
    String token = await storage.read(key: 'jwt_token') ?? '';
    bool isUpdated = await userService.updateProfilePicture(token, userImage.value!, userImageName.value!);

    if (isUpdated) {
      update();
    } else {
      return;
    }
    update();
  }

  @override
  void onInit() {
    getMyDetails();

    super.onInit();
  }
}