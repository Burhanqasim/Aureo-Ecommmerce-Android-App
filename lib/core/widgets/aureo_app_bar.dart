import 'package:aureo/core/theme/app_colors,dart.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../routes/app_route.dart';

class AureoAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AureoAppBar({
    super.key,
    this.title = "Aureo",
    this.showBackButton = false,
    this.showSearch = true,
    this.onSearchTap,
    this.onBackTap,
    this.icon,
    this.cartCount
  });

  final String title;
  final bool showBackButton;
  final bool showSearch;
  final VoidCallback? onSearchTap;
  final VoidCallback? onBackTap;
  final Icon? icon;
  final int? cartCount;

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final appBarPadding = screenHeight > 800 ? 8.0 : 6.0;
    final buttonSize = screenHeight > 800 ? 38.0 : 36.0;
    final iconSize = screenHeight > 800 ? 16.0 : 15.0;
    final titleFontSize = screenHeight > 800 ? 22.0 : 20.0;
    final subtitleFontSize = screenHeight > 800 ? 11.0 : 10.0;

    return Container(
      decoration: BoxDecoration(
          color: AppColors.primary,
          boxShadow: [
      BoxShadow(
      color: Colors.black.withValues(alpha: 0.1),
        blurRadius: 8,
        offset: Offset(0, 2)
    ),
    ]
      ),
      child: SafeArea(
          child: Padding(padding: EdgeInsets.all(8.0),
          child: Row(
            children: [
              if(showBackButton)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3.0),
                  child: GestureDetector(
                    onTap: onBackTap ?? ()=> Get.back(),
                    child: Container(
                      width: buttonSize,
                      height: buttonSize,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(FontAwesomeIcons.arrowLeft, color: Colors.white, size: iconSize),
                    ),
                  ),
                )
              else
                const SizedBox(width: 4),
              Expanded(child: Padding(
                  padding: const EdgeInsets.only(left: 6.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                        fontSize: titleFontSize
                    ),
                    ),
                    Text("Fashion Store", style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                      fontSize: subtitleFontSize,
                    )),
                  ],
                ),
              ),
              ),
              // action button
              if(showSearch)
                GestureDetector(
                  onTap: onSearchTap,
                  child: Container(
                    width: buttonSize,
                    height: buttonSize,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(FontAwesomeIcons.magnifyingGlass, color: Colors.white, size: iconSize),
                  ),
                ),
              // Icon in aureo app bar

                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: GestureDetector(
                    onTap: () {
                      if(cartCount == null || cartCount == 0){
                        Get.toNamed(Routes.products);
                      } else{
                        Get.toNamed(Routes.checkout);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      height: buttonSize,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icon != null)
                          IconTheme(
                            data: IconThemeData(
                              size: iconSize,
                              color: Colors.white,
                            ),
                            child: icon!,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            cartCount?.toString() ?? "0",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: titleFontSize,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

            ],
          )
          )
      ),
    );
  }


}
