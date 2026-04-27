import 'package:aureo/core/constants/app_images.dart';
import 'package:aureo/core/theme/app_colors,dart.dart';
import 'package:aureo/core/widgets/aureo_app_bar.dart';
import 'package:aureo/features/home/controller/home_controller.dart';
import 'package:aureo/features/home/widegts/category_chip.dart';
import 'package:aureo/features/home/widegts/product_card.dart';
import 'package:aureo/features/home/widegts/product_shimmer.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

import '../../../core/routes/app_route.dart';
import '../../cart/controller/cart_controller.dart';

class Homescreen extends GetView<HomeController> {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.find<CartController>();
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Obx(
              () => AureoAppBar(
            title: "Cart",
            showSearch: false,
            showBackButton: false,
            icon: Icon(
              FontAwesomeIcons.cartShopping,
              color: Colors.white,
              size: 16,
            ),
            cartCount: cartController.cartCount,
          ),
        ),
      ),
      // floatingActionButton: FloatingActionButton.extended(
      //     onPressed: (){
      //       controller.addSampleProduct();
      //     },
      //     label: Text("Add Product")),
      body: RefreshIndicator(
        onRefresh: ()async {
          controller.loadProducts();
        },
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                _buildcarousel(),
                SizedBox(height: 20),
                _buildCategories(),
                Padding(padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Featured Products",
                    style: Theme.of(context).textTheme.titleLarge,
                    ),
                    TextButton(onPressed: (){
                      Get.toNamed(Routes.products);
                    }, child: Text("See all"))
                  ],
                ),
                ),
                // Build Products
                _buildProucts(),
                SizedBox(height: 20),
              ],
            ),
          ))
    );
  }
  Widget _buildcarousel(){
    final carouselItems = [
      AppImages.aureo_banner1,
      AppImages.aureo_banner2,
      AppImages.aureo_banner3,
      AppImages.aureo_banner4,
      AppImages.aureo_banner5,
    ];
    return CarouselSlider(
        items: carouselItems.map((item) {
          return Builder(
            builder: (context) {
              return Container(
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.symmetric(horizontal: 5.0),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(12),
                      child: Image.asset(item, fit: BoxFit.cover, width: double.infinity, height: 160),
                    ),
                  ],
                ),
              );
            }
          );
        },).toList(),
        options: CarouselOptions(
          height: 160,
          autoPlay: true,
          enlargeCenterPage: true,
          enableInfiniteScroll: true,
          autoPlayInterval: Duration(seconds: 3),
          autoPlayAnimationDuration: Duration(microseconds: 600),
          autoPlayCurve: Curves.fastOutSlowIn,
          viewportFraction: 0.9
        )
    );
  }

  Widget _buildCategories(){
    final categories = [
      {
        "name": "All",
        "icon": FontAwesomeIcons.grip,
      },
      {
        "name": "Electronics",
        "icon": FontAwesomeIcons.laptopCode,
      },
      {
        "name": "Fashion",
        "icon": FontAwesomeIcons.shirt,
      },
      {
        "name": "Home",
        "icon": FontAwesomeIcons.house,
      },
      {
        "name": "Sports",
        "icon": FontAwesomeIcons.football,
      },
    ];

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
          itemBuilder: (context, index){
          return Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            child: CategoryChip(
                lable: categories[index]["name"] as String,
                icon: categories[index]["icon"] as IconData,
                isSelected: true,
                onTap: (){}),
          );
          }),
    );
  }
  Widget _buildProucts(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Obx(()=> controller.isLoading.value ?
          GridView.builder(
          itemCount: 6,
          shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(0),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
            childAspectRatio: 0.75
            ),
            itemBuilder: (context, index) {
              return const ProductShimmer();
            },
          )
          :
          GridView.builder(
            physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.all(0),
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
                onAddToCart: (){
                    controller.addToCart(product.id);
                },
                onToggleFavorite: (){
                    controller.toggleFavourite(product.id);
                },
              );
        },
          ),
      ),
    );

  }

}
