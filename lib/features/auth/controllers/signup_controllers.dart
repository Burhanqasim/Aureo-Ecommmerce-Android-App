import 'package:aureo/core/routes/app_route.dart';
import 'package:aureo/core/services/firebase_auth_service.dart';
import 'package:aureo/core/services/firestore_services.dart';
import 'package:aureo/core/theme/app_colors,dart.dart';
import 'package:aureo/features/auth/models/user_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SignupController extends GetxController{
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  late TextEditingController phoneController;

  final isPasswordVisible =false.obs;
  final isLoading = false.obs;
  final FirebaseAuthService _firebaseAuthService = FirebaseAuthService();
  final FireStoreService _fireStoreService = FireStoreService();

  @override
  void onInit() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    phoneController = TextEditingController();
    confirmPasswordController = TextEditingController();
    // TODO: implement onInit
    super.onInit();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    confirmPasswordController.dispose();
    // TODO: implement onClose
    super.onClose();
  }

  void togglePasswordVisibility(){
    isPasswordVisible.toggle();
  }

  //sign up user
  void signupUser() async {
    if(emailController.text.isEmpty || passwordController.text.isEmpty || phoneController.text.isEmpty) {
      Get.snackbar("Error", "Please fill all the fields",
      snackPosition: SnackPosition.BOTTOM,
        borderRadius: 12,
        margin: EdgeInsets.all(16),
        // backgroundColor: Color.red,
        // colorText: Colors.white;
      );
      return;

    }
    isLoading.value = true;

    try{
      // Step 1: Create user FireBase Authentication
      final userCredentials  = await _firebaseAuthService.signIn(
          email: emailController.text.trim(),
          password: passwordController.text);

      // Step 2: Create User Model with Sign up Data
      final user =  UserModel(
          uid: userCredentials.user!.uid,
          email: emailController.text.trim(),
          phone: phoneController.text.trim(),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now()
      );

      // Step 3: Save UserData to FireStore
      await _fireStoreService.saveUserData(user);

      // Step 4: Show success to SnackBar
      Get.offAllNamed(Routes.home);
      Get.snackbar("Success", "Account created successfully",
        snackPosition: SnackPosition.BOTTOM,
        borderRadius: 12,
        margin: EdgeInsets.all(16),
        // backgroundColor: ,
        // colorText:
      );
    } catch (e){
      debugPrint("Error------------------------$e");
      Get.snackbar("Signup Failed", e.toString(),
          snackPosition: SnackPosition.BOTTOM,
          borderRadius: 12,
          margin: EdgeInsets.all(16),
      );
    } finally {
      isLoading.value = false;
    }
  }
}

