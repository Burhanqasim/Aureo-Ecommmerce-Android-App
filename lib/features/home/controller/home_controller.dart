import 'package:aureo/core/repository/product_repository.dart';
import 'package:aureo/core/services/firebase_auth_service.dart';
import 'package:aureo/features/favourite/controller/favourite_controller.dart';
import 'package:get/get.dart';

import '../../../core/model/product_model.dart';
import '../../../core/routes/app_route.dart';
import '../../cart/controller/cart_controller.dart';

class HomeController extends GetxController {
  final FirebaseAuthService _firebaseAuthService = FirebaseAuthService();
  final ProductRepository _productRepository = ProductRepository();
  final isLoading = false.obs;
  final products = <Product>[].obs;
  // final allProducts = <Product>[].obs;
  // final selectCategory = ''.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    loadProducts();
    ever(Get.find<FavouriteController>().favouriteIds, (_) {
      _syncFavouriteStatus();
    },);
    super.onInit();
  }

  void _syncFavouriteStatus() async {
      final favoriteController = Get.find<FavouriteController>();
      final favoriteIds = favoriteController.favouriteIds;

      // Update Product List
      products.value = products.map((product) {
        return product.copyWith(isFavorite: favoriteIds.contains(product.id));
      },).toList();
  }

  // toggle favorites
  void toggleFavourite(String productId){
    final favController = Get.find<FavouriteController>();
    favController.toggleFavourite(productId);
  }

  // add to cart in home view
  void addToCart(String productId){
    final product = products.firstWhereOrNull((product) => product.id == productId);
    if (product == null){
      Get.snackbar("Error", "Product is not found" ,snackPosition: SnackPosition.BOTTOM);
      return;
    }

    final cartController = Get.find<CartController>();
    cartController.addToCart(product, quantity: 1);
  }

  void loadProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = "";
      final fetchedProducts = await _productRepository.getAllProducts();
      // Sync favouriteStatus from favourite controller with fetched product
      final favoriteController = Get.find<FavouriteController>();
      final favouriteIds = favoriteController.favouriteIds;
      // Update Products with correct favourite status
      final updatedProducts = fetchedProducts.map((product) {
        return product.copyWith(isFavorite: favouriteIds.contains(product.id));
      }).toList();
      products.value = updatedProducts;
      // this comment was an error
      // products.value = fetchedProducts;
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void refreshProduct() {
    loadProducts();
  }



  void logout() async {
    try {
      isLoading.value = true;
      await _firebaseAuthService.signOut();
      Get.offAllNamed(Routes.login);
    } catch (e) {
      Get.snackbar(
          "Logout Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }


  final sampleProducts = [
    Product(
      id: '',
      name: 'iPhone 15 Pro Max',
      description:
      'Latest Apple iPhone with A17 Pro chip, titanium design, and advanced camera system',
      price: 1199.99,
      rating: 4.8,
      reviewCount: 2847,
      imageUrl:
      'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/iphone-15-pro-finish-select-202309-6-7inch-naturaltitanium?wid=5120&hei=2880&fmt=p-jpg&qlt=80&.v=1692845702285',
      category: 'Electronics',
      stock: 50,
      createdAt: DateTime.now(),
    ),
    Product(
      id: '',
      name: 'Samsung Galaxy S24 Ultra',
      description:
      'Flagship Samsung phone with S Pen, 200MP camera, and AI features',
      price: 1299.99,
      rating: 4.7,
      reviewCount: 1923,
      imageUrl:
      'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=800&h=800&fit=crop',
      category: 'Electronics',
      stock: 45,
      createdAt: DateTime.now(),
    ),
    Product(
      id: '',
      name: 'Sony WH-1000XM5',
      description:
      'Premium noise-cancelling wireless headphones with exceptional sound quality',
      price: 399.99,
      rating: 4.9,
      reviewCount: 5621,
      imageUrl:
      'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb?w=800&h=800&fit=crop',
      category: 'Electronics',
      stock: 100,
      createdAt: DateTime.now(),
    ),
    Product(
      id: '',
      name: 'Nike Air Max 270',
      description:
      'Comfortable running shoes with Max Air cushioning and breathable mesh',
      price: 159.99,
      rating: 4.6,
      reviewCount: 3214,
      imageUrl:
      'https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/zwxes8uud05rkuei1mpt/air-max-270-shoes-2V5C4p.png',
      category: 'Fashion',
      stock: 200,
      createdAt: DateTime.now(),
    ),
    Product(
      id: '',
      name: 'Levi\'s 501 Original Jeans',
      description: 'Classic straight-fit jeans, the original since 1873',
      price: 89.99,
      rating: 4.5,
      reviewCount: 8912,
      imageUrl:
      'https://lsco.scene7.com/is/image/lsco/005010101-front-pdp?fmt=jpeg&qlt=70&resMode=sharp&fit=crop,1&op_usm=0.6,0.6,8&wid=2000&hei=1840',
      category: 'Fashion',
      stock: 150,
      createdAt: DateTime.now(),
    ),
    Product(
      id: '',
      name: 'Adidas Ultraboost 22',
      description:
      'High-performance running shoes with responsive Boost cushioning',
      price: 189.99,
      rating: 4.7,
      reviewCount: 2156,
      imageUrl:
      'https://assets.adidas.com/images/h_840,f_auto,q_auto,fl_lossy,c_fill,g_auto/fbaf991a78bc4896a3e9ad7800abcec6_9366/Ultraboost_22_Shoes_Black_GZ0127_01_standard.jpg',
      category: 'Sports',
      stock: 80,
      createdAt: DateTime.now(),
    ),
    Product(
      id: '',
      name: 'KitchenAid Stand Mixer',
      description:
      'Professional 5-quart stand mixer with 10 speeds and multiple attachments',
      price: 449.99,
      rating: 4.9,
      reviewCount: 12453,
      imageUrl:
      'https://images.unsplash.com/photo-1570222094114-d054a817e56b?w=800&h=800&fit=crop',
      category: 'Home',
      stock: 60,
      createdAt: DateTime.now(),
    ),
    Product(
      id: '',
      name: 'Dyson V15 Detect',
      description:
      'Cordless vacuum with laser detection and advanced filtration',
      price: 749.99,
      rating: 4.8,
      reviewCount: 4567,
      imageUrl:
      'https://images.unsplash.com/photo-1558317374-067fb5f30001?w=800&h=800&fit=crop',
      category: 'Home',
      stock: 40,
      createdAt: DateTime.now(),
    ),
    Product(
      id: '',
      name: 'Wilson Evolution Basketball',
      description: 'Official size composite leather basketball, indoor use',
      price: 69.99,
      rating: 4.8,
      reviewCount: 6234,
      imageUrl:
      'https://images.unsplash.com/photo-1546519638-68e109498ffc?w=800&h=800&fit=crop',
      category: 'Sports',
      stock: 120,
      createdAt: DateTime.now(),
    ),
    Product(
      id: '',
      name: 'MacBook Pro 14"',
      description:
      'M3 Pro chip, 18GB RAM, 512GB SSD, Liquid Retina XDR display',
      price: 1999.99,
      rating: 4.9,
      reviewCount: 1834,
      imageUrl:
      'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/mbp14-spacegray-select-202310?wid=904&hei=840&fmt=jpeg&qlt=90&.v=1697230830200',
      category: 'Electronics',
      stock: 30,
      createdAt: DateTime.now(),
    ),
  ];

  Future<void> addSampleProduct() async {
    try {
      isLoading.value = true;
      for (final product in sampleProducts) {
        await _productRepository.addProduct(product);
      }
      Get.snackbar("Success", "10 Sample Added");
    } catch(e){
      throw Exception("Failed to add sample products : $e");
    } finally {
      isLoading.value = false;
    }
  }


}