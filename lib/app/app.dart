import 'package:aureo/core/constants/app_strings.dart';
import 'package:aureo/core/routes/app_pages.dart';
import 'package:aureo/core/services/firebase_auth_service.dart';
import 'package:aureo/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get.dart';

import '../core/routes/app_route.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // check if user already logged in
    final authService = FirebaseAuthService();
    final initialRoute = authService.isLoggedIn ? Routes.home : Routes.login;
    return GetMaterialApp(
      title: AppStrings.appName,
      theme: Apptheme.light,
      // initialRoute: Routes.login,
      initialRoute: initialRoute,
      getPages: AppPages.pages,
      debugShowCheckedModeBanner: false,
    );
  }
}

