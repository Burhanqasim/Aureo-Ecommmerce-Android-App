import 'package:aureo/core/bindings/auth_bindings.dart';
import 'package:aureo/features/auth/bindings/forgot_password_binding.dart';
import 'package:aureo/features/auth/bindings/login_binding.dart';
import 'package:aureo/features/auth/bindings/signup_binding.dart';
import 'package:aureo/features/auth/views/forgot_password_view.dart';
import 'package:aureo/features/auth/views/login_view.dart';
import 'package:aureo/features/auth/views/signup_view.dart';
import 'package:aureo/features/dashboard/bindings/dashboard_bindings.dart';
import 'package:aureo/features/dashboard/views/dashboard_veiw.dart';
import 'package:aureo/features/home/Bindings/home_binding.dart';
import 'package:aureo/features/home/views/homeScreen.dart';
import 'package:aureo/features/orders/bindings/checkout_bindings.dart';
import 'package:aureo/features/orders/bindings/order_bindings.dart';
import 'package:aureo/features/orders/views/checkout_view.dart';
import 'package:aureo/features/orders/views/order_veiw.dart';
import 'package:aureo/features/products/bindings/product_bindings.dart';
import 'package:aureo/features/products/views/product_view.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'app_route.dart';
class AppPages{
  static final pages = <GetPage<dynamic>>[
    GetPage(
        name: Routes.login,
        page:() => LoginView(),
        bindings: [LoginBinding(), AuthBinding()]

    ),

    GetPage(
        name: Routes.signup,
        page: ()=> SignupView(),
      bindings: [SignupBinding(), AuthBinding()]
    ),

    GetPage(
        name: Routes.forgotPassword,
        page: () =>ForgotPasswordView(),
        bindings: [ForgotPasswordBinding(), AuthBinding()]
    ),

    GetPage(name: Routes.home,
        page: ()=> DashboardView(),
      binding:  DashboardBindings(),
    ),

    GetPage(
        name: Routes.products,
        page: ()=> ProductView(),
      binding: ProductBinding()
    ),
    GetPage(name: Routes.checkout,
        page: ()=> CheckoutView(),
        binding: CheckoutBindings()
    ),
    GetPage(
        name: Routes.order,
        page: ()=> OrderScreen(),
      binding: OrderBinding(),
    )


  ];
}