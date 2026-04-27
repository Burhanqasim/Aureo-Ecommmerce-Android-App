import 'package:aureo/core/theme/app_colors,dart.dart';
import 'package:aureo/features/cart/veiw/cart_view.dart';
import 'package:aureo/features/dashboard/controllers/dashboard_controllers.dart';
import 'package:aureo/features/favourite/view/favourite_view.dart';
import 'package:aureo/features/home/views/homeScreen.dart';
import 'package:aureo/features/profile/view/profile_view.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      const Homescreen(),
      const CartView(),
      const FavouriteView(),
      const ProfileView(),
    ];
    return Obx(() => Scaffold(
      body: pages[controller.currentIndex.value],
      bottomNavigationBar: CurvedNavigationBar(
        index: controller.currentIndex.value,
          height: 70,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          color: AppColors.primary,
          animationCurve: Curves.easeInOut,
          animationDuration: Duration(microseconds: 400),
          onTap: (index) =>
          controller.changeTAb(index),
          items: [
            Icon(FontAwesomeIcons.house, size: 24, color: Colors.white),
            Icon(FontAwesomeIcons.bagShopping, size: 24, color: Colors.white),
            Icon(FontAwesomeIcons.heart, size: 24, color: Colors.white),
            Icon(FontAwesomeIcons.user, size: 24, color: Colors.white)
          ]
      ),
    ));
  }
}

