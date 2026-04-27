import 'package:aureo/core/repository/favourites_repository.dart';
import 'package:aureo/core/repository/product_repository.dart';
import 'package:get/get.dart';

import '../../../core/model/product_model.dart';

class FavouriteController extends GetxController {
  // bool isFavourite(String productId) => favouriteIds.contains(productId);
  final FavouriteRepository _favouriteRepository = FavouriteRepository();
  final ProductRepository _productRepository = ProductRepository();
  final favoriteProducts = <Product>[].obs;
  final favouriteIds = <String>[].obs;
  final isLoading = true.obs;

  //oninit
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    loadFavourite();
  }

  // Load Favourite Ids and Corresponding Products
  Future<void> loadFavourite() async {
    try {
      isLoading.value = true;
      final ids = await _favouriteRepository.getFavouriteProductsIds();
      favouriteIds.value = ids;
      if(ids.isNotEmpty){
        final products = await Future.wait(ids.map((id) => _productRepository.getProductById(id)));

        // filter
        final validProduct = products.whereType<Product>().map((product) {
          return product.copyWith(isFavorite: true);
        },).toList();
        favoriteProducts.value = validProduct;
      } else {
        favoriteProducts.clear();
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to load favourite product $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleFavourite(String productId) async {
    try {
      if(favouriteIds.contains(productId)){
        // removeFromFavourites this func we made in favourite repository
        await _favouriteRepository.removeFromFavourites(productId);
        favouriteIds.remove(productId);
        favoriteProducts.removeWhere((product) => product.id == productId);
        Get.snackbar(
            "Removed", "Product remove from favourite",
            snackPosition: SnackPosition.BOTTOM
        );
      } else {
        // addToFavorites this func we made in favourite repository
        await _favouriteRepository.addToFavorites(productId);
        favouriteIds.add(productId);
        // getProductById this function we made in Product Repository
        // we are making isFavourite true in product repository
        final product = await _productRepository.getProductById(productId);
        if (product != null) {
          // we are making isFavourite true in product repository
          favoriteProducts.add(product.copyWith(isFavorite: true));
        }
        Get.snackbar("Added", "Product added to Favourite", snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to toggle Favourite $e", snackPosition: SnackPosition.BOTTOM);
    }
  }

  //  Check if a product is Favourite
  bool isFavourite(String productId){
    return favouriteIds.contains(productId);
  }

  // Refresh Favourites
void refreshFavourites() async {
    await loadFavourite();
}
}
