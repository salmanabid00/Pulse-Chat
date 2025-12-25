import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/data/services/auth_service.dart';
import '../../../../app/data/services/user_service.dart';
import '../../../../app/data/models/user_model.dart';

class ProfileController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();
  final UserService _userService = Get.find<UserService>();

  final user = Rxn<UserModel>();
  final nameController = TextEditingController();
  final isEditing = false.obs;

  @override
  void onInit() {
    super.onInit();
    final uid = _authService.currentUser.value?.uid;
    if (uid != null) {
      user.bindStream(_userService.streamUser(uid));
      // Initialize controller when user data loads?
      ever(user, (u) {
        if (u != null && !isEditing.value) {
          nameController.text = u.name ?? '';
        }
      });
    }
  }

  void toggleEdit() {
    isEditing.value = !isEditing.value;
    if (!isEditing.value) {
      // Save
      updateProfile();
    }
  }

  Future<void> updateProfile() async {
    if (user.value == null) return;
    
    final updatedUser = UserModel(
      id: user.value!.id,
      email: user.value!.email,
      name: nameController.text.trim(),
      photoUrl: user.value!.photoUrl,
      isOnline: user.value!.isOnline,
      lastSeen: user.value!.lastSeen,
    );

    await _userService.updateUser(updatedUser);
  }

  Future<void> signOut() async {
    await _authService.signOut();
    Get.offAllNamed('/sign_in');
  }
}
