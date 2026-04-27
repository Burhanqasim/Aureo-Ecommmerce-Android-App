import 'package:aureo/core/services/firebase_auth_service.dart';
import 'package:aureo/core/services/firestore_services.dart';
import 'package:get/get.dart';

class AuthBinding extends Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.put<FirebaseAuthService>(FirebaseAuthService());
    Get.put<FireStoreService>(FireStoreService());
  }

}