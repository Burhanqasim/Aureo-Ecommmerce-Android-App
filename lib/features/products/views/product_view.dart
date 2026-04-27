import 'package:aureo/core/theme/app_colors,dart.dart';
import 'package:aureo/core/widgets/aureo_app_bar.dart';
import 'package:aureo/features/products/controllers/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../home/widegts/product_card.dart';
import '../../home/widegts/product_shimmer.dart';

class ProductView extends GetView<ProductController> {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AureoAppBar(
        title: controller.category ?? "All Products",
        showBackButton: true,
        showSearch: false,
      ),
      body: Column(
        children: [
          Obx(()=>
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${controller.totalCount} Products",
                style: Theme.of(context).textTheme.titleLarge),
                if (!controller.isLoading.value)
                  Text("Page ${controller.currentPage.value} of ${controller.totalPages.value}",
                  style: Theme.of(context).textTheme.titleLarge),
              ],
            )
          ),
          Divider(color: AppColors.border, height: 2,),
          // Product Grid
          Expanded(
            child: Obx(()=>
            controller.isLoading.value
                ? _buildLoadingState()
                : controller.products.isEmpty
                ? _buildEmptyState(context) // Empty State
                : _buildProductGrid(context)// products Load
            ),
          ),

          // Pagination Control
          Obx(()=> controller.isLoading.value || controller.products.isEmpty ?
            SizedBox.shrink() : _buildPaginationControl()
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState(){
    return GridView.builder(
      itemCount: 6,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.75
      ),
      itemBuilder: (context, index) {
        return const ProductShimmer();
      },);
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(FontAwesomeIcons.shop, size: 80, color: AppColors.primary),
          const SizedBox(height: 16),
          Text("No Products Found", style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 8,),
          Text(controller.category != null ? "No Products found for this Category" : "No Products Available",
          style: Theme.of(context).textTheme.bodyMedium,
          )
        ],
      ),
    );
  }

  Widget _buildProductGrid(BuildContext context) {
    return RefreshIndicator(
        onRefresh: () async => controller.refreshProducts(),
      child: GridView.builder(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: EdgeInsets.all(16),
        itemCount: controller.products.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final product = controller.products[index];
          return ProductCard(
            product: product,
            onAddToCart: (){},
            onToggleFavorite: (){
            },
          );
        },
      ),
    );
  }

  Widget _buildPaginationControl() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // previous button
              _buildPageButton(icon: FontAwesomeIcons.chevronLeft,
                  onTap: controller.canGoBack
                      ? ()=> controller.goToPreviousPage()
                      : null
              ),
              const SizedBox(width: 8),
              // pages number
              ...controller.visiblePageNumbers.map(
                      (pageNumber)=> Padding(padding: EdgeInsets.symmetric(horizontal: 4),
                          child: _buildPageNumber(pageNumber)
                      ),
              ),
              // next button
              SizedBox(height: 8),
              _buildPageButton(icon: FontAwesomeIcons.chevronRight,
                  onTap: controller.canGoNext
                      ? controller.goToNextPage
                      : null
              ),
            ],
          ),
          // page info text
          Obx(()=> Text("Page ${controller.currentPage.value} of ${controller.totalPages.value}",
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 12
            )))
        ],
      ),
    );
  }

  Widget _buildPageButton({
  required IconData icon,
  required VoidCallback? onTap}){
    final isEnabled = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: isEnabled ? AppColors.primary : AppColors.border.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: isEnabled ? Colors.white : AppColors.textsecondary),
      ),
    );
  }

  Widget _buildPageNumber(int pageNumber){
    return Obx((){
     final isCurrentPage = controller.currentPage.value == pageNumber;
     return GestureDetector(
       onTap: ()=> controller.goToSpecificPage(pageNumber),
       child: Container(
         height: 40,
         width: 40,
         decoration: BoxDecoration(
           color: isCurrentPage ? AppColors.primary : Colors.white,
           border : Border.all(color: isCurrentPage ? AppColors.primary : Colors.white),
           borderRadius: BorderRadius.circular(8),
         ),
         child: Center(
           child: Text("$pageNumber", style: TextStyle(
             fontSize: 14,
             fontWeight: FontWeight.w600,
             color: isCurrentPage ? Colors.white : AppColors.primary
           )
           ),
         ),
       ),
     );
    });
  }
}
