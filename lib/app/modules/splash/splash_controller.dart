import 'package:get/get.dart';
import '../../../../app/routes/app_routes.dart';
import '../../data/services/auth_service.dart';

class SplashController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  @override
  void onReady() {
    super.onReady();
    _initSequence();
  }

  Future<void> _initSequence() async {
    await Future.delayed(const Duration(seconds: 2));
    
    // Check Auth Status
    if (_authService.currentUser.value != null) {
      Get.offAllNamed(Routes.HOME);
    } else {
      Get.offAllNamed(Routes.SIGN_IN);
    }
  }
}
