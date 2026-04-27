import 'package:aureo/core/model/product_model.dart';
import 'package:aureo/core/repository/product_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  final ProductRepository _productRepository = ProductRepository();
  final products = <Product>[].obs;
  final isLoading = true.obs;

  final currentPage = 1.obs;
  final totalPages = 0.obs;
  final totalCount = 0.obs;
  final hasMore = true.obs;
  final int pageSize = 5;
  String? category;

  @override
  void onInit() {
    // category Get.arguments as String?;
    // TODO: implement onInit
    super.onInit();
    loadProducts();
  }

  // get Paginated Products Function call
  Future<void> loadProducts() async {
    try {
      isLoading.value = true;
      final result = await _productRepository.
      getProductWithPagination(
          page: currentPage.value,
          pageSize: pageSize,
        category: category
      );
      final fetchProducts = result["products"] as List<Product>;
      products.value = fetchProducts;
      totalPages.value = result["totalPages"] as int;
      totalCount.value = result['totalCount'] as int;
      hasMore.value = result["hasMore"] as bool;
    }
    catch (e) {
      Get.snackbar("Sorry", "Failed to load Products", snackPosition: SnackPosition.BOTTOM);
      debugPrint("Error ---------------------------> $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Pagination (Go to Next Page)
Future<void> goToNextPage() async {
    if (currentPage < totalPages.value){
      currentPage.value++;
      await loadProducts();
    }
}

// Go to Precvious Page
Future<void> goToPreviousPage() async {
    if(currentPage.value > 1){
      currentPage.value--;
      await loadProducts();
    }
}

// Go to Specific Page
Future<void> goToSpecificPage(int page) async {
    if(page >=1 && page <= totalPages.value  && page != currentPage.value) {
      currentPage.value = page;
      await loadProducts();
    }
}

// Refresh Products
Future<void> refreshProducts() async {
    currentPage.value = 1;
    await loadProducts();
}

  bool get canGoNext => currentPage.value < totalPages.value;
  bool get canGoBack => currentPage.value > 1;

  // Get List of Page Number display (max 5 at a time)
  List<int> get visiblePageNumbers {
    if (totalPages.value <=5){
      return List.generate(totalPages.value, (index) => index + 1); // lenght generate
    }
    final current = currentPage.value;
    final total = totalPages.value;

    if (current <= 3){
      return [1,2,3,4,5];
    } else if (current >= total - 2){
      return [total-4, total -3, total -1, total];
    } else {
      return [current -2, current-1, current + 1, current +2];
    }
  }



}