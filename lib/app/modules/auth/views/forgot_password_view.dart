import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../controllers/auth_controller.dart';

class ForgotPasswordView extends GetView<AuthController> {
  const ForgotPasswordView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Reuse email controller or create a new one? 
    // Usually easier to reuse or have a dedicated one. Let's send the text from a local controller to keep it clean or use the one in controller.
    // AuthController has one emailController used for Sign In. Using it here might pre-fill it if user typed in Sign In, which is good.
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Forgot Password')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Enter your email to receive a password reset link.',
              style: TextStyle(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: controller.emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 24),
            Obx(() => ElevatedButton(
              onPressed: controller.isLoading.value 
                  ? null 
                  : () => controller.transformResetPassword(controller.emailController.text.trim()),
              child: controller.isLoading.value 
                  ? CircularProgressIndicator(color: Colors.white) 
                  : const Text('Reset Password'),
            )),
          ],
        ),
      ),
    );
  }
}
