import 'package:get/get.dart';
import 'data/services/auth_service.dart';
import 'data/services/user_service.dart';
import 'data/services/chat_service.dart';
import 'data/services/notification_service.dart';
import 'lifecycle_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(UserService());
    Get.put(ChatService());
    Get.put(AuthService());
    Get.put(NotificationService());
    Get.put(LifecycleController());
  }
}
