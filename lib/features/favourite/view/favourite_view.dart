import 'package:aureo/core/theme/app_colors,dart.dart';
import 'package:aureo/core/widgets/aureo_app_bar.dart';
import 'package:aureo/features/favourite/controller/favourite_controller.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../home/widegts/product_card.dart';
import '../../home/widegts/product_shimmer.dart';

class FavouriteView extends GetView<FavouriteController> {
  const FavouriteView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AureoAppBar(
        title: "Favourites",
        showSearch: false,
        showBackButton: false,
      ),
      body: Obx(() => controller.isLoading.value
          ? _buildLoadingState() :
          controller.favoriteProducts.isEmpty ?
              _buildEmptyState(context) :
              _buildFavouriteProducts(context)
      )
    );
  }
  
  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(FontAwesomeIcons.heart,
            size: 80,
            color: AppColors.primary,
          ),
          const SizedBox(height: 20),
          Text("No Favourite yet", style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.textsecondary
          ),),
          const SizedBox(height: 30),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12
                ),
              ),
              onPressed: () {

              }, child: Text("Explore Products", style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.white
          ),))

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
      },
    );
  }
  
  Widget _buildFavouriteProducts(BuildContext context){
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.all(16),
      itemCount: controller.favoriteProducts.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        final product = controller.favoriteProducts[index];
        return ProductCard(
          product: product,
          onAddToCart: (){},
          onToggleFavorite: (){
            controller.toggleFavourite(product.id);
          },
        );
      },
    );
  } 
  
}
