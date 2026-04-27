import 'package:aureo/core/services/firebase_auth_service.dart';
import 'package:aureo/core/theme/app_colors,dart.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/routes/app_route.dart';

class LoginController extends GetxController{
  late TextEditingController emailController;
  late TextEditingController passwordController;
  final FirebaseAuthService _firebaseAuthService = FirebaseAuthService();
  final isPasswordVisible =false.obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    // TODO: implement onInit
    super.onInit();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    // TODO: implement onClose
    super.onClose();
  }

  void togglePasswordVisibility(){
    isPasswordVisible.toggle();
  }

  void Login() async {
    if(emailController.text.isEmpty || passwordController.text.isEmpty){
      Get.snackbar("Success", "Login Successful",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: AppColors.primary,
          colorText: Colors.white,
          borderRadius: 12,
          margin: EdgeInsets.all(16),
      );
      return;
    }
    isLoading.value = true;

    try{
      await _firebaseAuthService.signIn(
          email: emailController.text,
          password: passwordController.text);
      Get.snackbar("Success", "SignIn Successfully",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primary,
        colorText: Colors.white,
        borderRadius: 12,
        margin: EdgeInsets.all(16),
      );
      Get.offAllNamed(Routes.home);
    } catch(e) {
      debugPrint("Error---------------------------$e");
      Get.snackbar("Error", "Login Failed ${e.toString()}",
      snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColors.primary,
        colorText: Colors.white,
        borderRadius: 12,
        margin: EdgeInsets.all(16),
      );
    }
    finally {
      isLoading.value = false;
    }
  }

}