import 'package:aureo/core/theme/app_colors,dart.dart';
import 'package:aureo/core/widgets/aureo_app_bar.dart';
import 'package:aureo/features/profile/controller/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AureoAppBar(
        title: "Profile",
        showBackButton: false,
        showSearch: false,
      ),
      body: Column(
        children: [
          // Profile header
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 30),
            color: AppColors.primary.withValues(alpha: 0.5),
            child: Column(
              children: [
                Container(
                  width:80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle
                  ),
                  child: Icon(
                      FontAwesomeIcons.user,
                      size: 40,
                      color: Colors.white,
                  ),
                  ),
                const SizedBox(height: 16),
                Text(
                  controller.userEmail,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textprimary,
                  ),
                  ),
              ],
            ),
          ),
      const SizedBox(height: 20),
      // Menu items
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                _buildMenuItem(context: context, title: "Edit Profile", icon: FontAwesomeIcons.userPen, onTap: (){}),
                _buildMenuItem(context: context, title: "Address", icon: FontAwesomeIcons.locationDot, onTap: (){}),
                _buildMenuItem(context: context, title: "Payment Method", icon: FontAwesomeIcons.creditCard, onTap: (){}),
                _buildMenuItem(context: context, title: "Order History", icon: FontAwesomeIcons.clockRotateLeft, onTap: (){}),
                _buildMenuItem(context: context, title: "Help and Support", icon: FontAwesomeIcons.circleQuestion, onTap: (){}),
              ],
            ),
          ),


      // logout Button
     Padding(
       padding: const EdgeInsets.symmetric(horizontal: 16.0),
       child:
       SizedBox(
         width: double.infinity,
         child: Obx(() =>
             ElevatedButton(
             style: ElevatedButton.styleFrom(
               backgroundColor: AppColors.primary,
               padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
             ),
               onPressed: controller.logout,
               child: controller.isLoading.value ?
               CircularProgressIndicator(color: Colors.white,strokeWidth: 2) :
               Text("Logout", style: Theme.of(context).textTheme.titleMedium?.copyWith(
                 color: Colors.white,
               ),)),
         ),
       ),
     )

      ],
      ),
    );
  }

  Widget _buildMenuItem ({required BuildContext context, required String title, required icon, required onTap}) {
    return Container(
      margin: EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(icon, color: AppColors.primary, size: 24),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: AppColors.textprimary
        )),
        trailing: Icon(FontAwesomeIcons.chevronRight, color: AppColors.primary),
        onTap: onTap,
      ),
    );
  }

}
