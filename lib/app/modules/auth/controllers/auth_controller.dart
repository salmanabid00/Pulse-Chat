import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get.dart';
import '../../../data/services/auth_service.dart';
import '../../../data/services/user_service.dart';
import '../../../data/models/user_model.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController(); // For Sign Up

  final isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    super.onClose();
  }

  Future<void> signIn() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields', snackPosition: SnackPosition.BOTTOM);
      return;
    }
    
    isLoading.value = true;
    try {
      await _authService.signIn(emailController.text.trim(), passwordController.text.trim());
      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar('Sign In Failed', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signUp() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty || nameController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields', snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoading.value = true;
    try {
      await _authService.signUp(emailController.text.trim(), passwordController.text.trim());
      // Create User Document
      final user = Get.find<AuthService>().currentUser.value;
      if (user != null) {
        await Get.find<UserService>().createUser(UserModel(
          id: user.uid,
          email: user.email,
          name: nameController.text.trim(),
          isOnline: true,
          lastSeen: DateTime.now(),
        ));
      }
      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar('Sign Up Failed', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
  
  void goToSignUp() {
    Get.toNamed('/sign_up');
  }
  
  void goToSignIn() {
    Get.back();
  }

  Future<void> transformResetPassword(String email) async {
    if (email.isEmpty) {
      Get.snackbar('Error', 'Please enter your email', snackPosition: SnackPosition.BOTTOM);
      return;
    }
    isLoading.value = true;
    try {
      await _authService.resetPassword(email);
      Get.snackbar('Success', 'Password reset email sent', snackPosition: SnackPosition.BOTTOM);
      Get.back();
    } catch (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
