import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../core/routes/app_route.dart';

class ForgotPasswordController extends GetxController {
  late TextEditingController emailController;
  
  final isLoading  = false.obs;
  
  @override
  void onInit() {
    emailController = TextEditingController();
    // TODO: implement onInit
    super.onInit();
  }
  
  void navigateToLogin(){
    Get.offNamed(Routes.login);
  }
  
}