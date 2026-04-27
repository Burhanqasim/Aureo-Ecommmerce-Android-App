import 'package:aureo/features/orders/controllers/chekOut_controllers.dart';
import 'package:get/get.dart';

class CheckoutBindings extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<CheckOutController>(() => CheckOutController());
  }
}