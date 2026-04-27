import 'package:aureo/features/auth/controllers/signup_controllers.dart';
import 'package:get/get.dart';

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<SignupController>(()=> SignupController());
  }

}