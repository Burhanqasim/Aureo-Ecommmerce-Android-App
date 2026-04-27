import 'package:aureo/features/dashboard/controllers/dashboard_controllers.dart';
import 'package:aureo/features/profile/controller/profile_controller.dart';
import 'package:get/get.dart';

import '../../cart/controller/cart_controller.dart';
import '../../favourite/controller/favourite_controller.dart';
import '../../home/controller/home_controller.dart';

class DashboardBindings extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<CartController>(() => CartController());
    Get.lazyPut<FavouriteController>(() => FavouriteController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }

}