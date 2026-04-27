import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../core/repository/order_repository.dart';
import '../../../core/model/order_model.dart';

class OrderController extends GetxController {
  final OrderRepository _orderRepository = OrderRepository();
  final FirebaseAuth _auth = FirebaseAuth.instance;


  // State
  final RxList<Order> orders = <Order>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  String? get userId => _auth.currentUser?.uid;

  @override
  void onInit() {
    super.onInit();
    fetchUserOrders();
  }

  // Fetch all orders
  Future<void> fetchUserOrders() async {
    if (userId == null) return;

    try {
      isLoading.value = true;
      error.value = '';
      final result = await _orderRepository.getUserOrders();
      orders.assignAll(result);
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // Get single order
  Order? getOrderById(String id) {
    try {
      return orders.firstWhere((order) => order.id == id);
    } catch (_) {
      return null;
    }
  }
}
