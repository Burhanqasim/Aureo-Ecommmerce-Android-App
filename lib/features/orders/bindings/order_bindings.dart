import 'package:aureo/features/orders/controllers/orders_controller.dart';
import 'package:get/get.dart';

class OrderBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<OrderController>(() => OrderController());
  }

}