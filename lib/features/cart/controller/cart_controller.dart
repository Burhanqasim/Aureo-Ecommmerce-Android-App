import 'package:aureo/core/model/product_model.dart';
import 'package:get/get.dart';

import '../../../core/model/cart_item_model.dart';

class CartController extends GetxController{
  final RxList<CartItem> cartItems = <CartItem>[].obs;
  int get cartCount => cartItems.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice => cartItems.fold(0,(sum, item) => sum + item.totalPrice);

  // Add to Cart
  void addToCart(Product product, {int quantity = 0}){
    final existingIndex = cartItems.indexWhere((item) => item.product.id == product.id);

    if(existingIndex != -1){
      final existingItem = cartItems[existingIndex];
      final newQuantity = existingItem.quantity + quantity;

      // check stock limit
      if(newQuantity <= product.stock){
        cartItems[existingIndex] = existingItem.copyWith(quantity: newQuantity);
      Get.snackbar(
          "Success",
          "Updated ${product.name} quantity to ${newQuantity}",
          snackPosition: SnackPosition.BOTTOM
      );
    } else {
      Get.snackbar(
          "Stock Limit",
          "Can not add more than ${product.stock} items ${product.name} to cart",
        snackPosition: SnackPosition.BOTTOM
      );
    }
    } else {
    // add new item to cart
  cartItems.add(CartItem(product: product, quantity: quantity));
  Get.snackbar("Success", "Added ${product.name} to cart", snackPosition: SnackPosition.BOTTOM);
  }
  }

  // Remove from cart
  void removeFromCart(String productId){
    cartItems.removeWhere((item) => item.product.id == productId);
  }

  // Update quantity
  void updateQuantity(String productId, int quantity){
    final index = cartItems.indexWhere((item) => item.product.id == productId);

    if(index != -1){
      if(quantity > 0 && quantity <= cartItems[index].product.stock) {
        cartItems[index] = cartItems[index].copyWith(quantity: quantity);
      }
    }
  }
  // clear cart
void clearCart(){
    cartItems.clear();
}
}