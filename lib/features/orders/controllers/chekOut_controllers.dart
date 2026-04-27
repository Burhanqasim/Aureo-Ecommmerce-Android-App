import 'package:aureo/core/model/order_item_model.dart';
import 'package:aureo/core/repository/order_repository.dart';
import 'package:aureo/features/cart/controller/cart_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../../core/model/order_model.dart' as models;
import '../../../core/routes/app_route.dart';

class CheckOutController extends GetxController {
  final CartController _cartController = Get.find<CartController>();
  final OrderRepository _orderRepository = OrderRepository();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  // Get Cart Items
  List<dynamic> get cartItems => _cartController.cartItems;

  // Calculate totalPrice
  double get totalPrice => _cartController.totalPrice;
  // Get current user ID
  String? get userId => _auth.currentUser?.uid;

  final isProcessing = false.obs;
  final paymentSuccess = false.obs;

  Future<void> processPayment() async {
      if(userId == null) {
        Get.snackbar("Error", "User not logged in",snackPosition: SnackPosition.BOTTOM);
        return;
      }
      if(cartItems.isEmpty){
        Get.snackbar("Error", "Cart is Empty", snackPosition: SnackPosition.BOTTOM);
        return;
      }
      try {
        isProcessing.value = true;
        paymentSuccess.value = false;

        await Future.delayed(Duration(seconds: 5)); // Stripe Payment Time
        // Mark payment as successful
        paymentSuccess.value = true;

        final orderItems = cartItems.map((cartItems) {
          return OrderItem(
              productId: cartItems.product.id,
              productName: cartItems.product.name,
              productImage: cartItems.product.imageUrl,
              quantity: cartItems.quantity, // use cartItem.quantity, NOT cartItem.product.quantity
              price: cartItems.product.price, //cartItems.product.totalPrice,
              totalPrice: totalPrice);
        }).toList();
        // Create order
        final order = models.Order(
            id: "",  // will be set by firestore
            userId: userId!,
            items: orderItems,
            totalPrice: totalPrice,
            status: "Pending",
            createdAt: DateTime.now());
        // this is orignal code which i have to run except try and catch block
        final orderID = await _orderRepository.createOrder(order);

        // this if condition suggested by chat gpt
        if (orderID == null || orderID.isEmpty) {
          Get.snackbar("Error", "Failed to create order", snackPosition: SnackPosition.BOTTOM);
          isProcessing.value = false;
          return;
        }

        // Cleat cart
        _cartController.clearCart();
        // Sucess Screen
        Get.offAllNamed(
          Routes.order,
          arguments: order.copyWith(id: orderID),
        );

        // Get.offAllNamed(Routes.home);

        Get.snackbar("Success", "Order placed successfully", snackPosition: SnackPosition.BOTTOM);
      } catch(e){
        paymentSuccess.value = false;
        print("<------------------$e--------------------->");
        Get.snackbar("Error", "Payment Failed", snackPosition: SnackPosition.BOTTOM);
      } finally {
        isProcessing.value = false;
      }
  }

  void cancelCheckout (){
    Get.back();
  }

 }