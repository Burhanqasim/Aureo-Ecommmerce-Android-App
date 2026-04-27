import 'package:aureo/core/services/firebase_auth_service.dart';
import 'package:get/get.dart';

import '../../../core/routes/app_route.dart';

class ProfileController extends GetxController {
  final FirebaseAuthService _authService = FirebaseAuthService();
  final isLoading = false.obs;
  String get userEmail => _authService.currentUser?.email ?? "User Email";



  void logout() async {
    try{
      isLoading.value = true;
      await _authService.signOut();
      Get.offAllNamed(Routes.login);
    } catch(e) {
      Get.snackbar("Login Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}