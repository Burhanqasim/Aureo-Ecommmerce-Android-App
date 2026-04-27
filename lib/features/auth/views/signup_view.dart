import 'package:aureo/features/auth/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

import '../../../core/constants/app_images.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routes/app_route.dart';
import '../../../core/theme/app_colors,dart.dart';
import '../controllers/signup_controllers.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});


  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final keyboardHeight = mediaQuery.viewInsets.bottom;
    final bottomSafeArea = mediaQuery.viewPadding.bottom;
    final formBottomOverLap = bottomSafeArea + 16;
    final cardTop = (screenHeight * 0.45 - keyboardHeight)
        .clamp(screenHeight * 0.25, screenHeight);
    final isKeyBoradVisible = keyboardHeight > 50;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          // Hero Backround
          Positioned.fill(child: _buildHeroBackground(isKeyBoradVisible)),

          // Welcome Text on Top
          Positioned(
              top: 60,
              left: 32,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.signupHeading1,
                    style: Theme
                        .of(context)
                        .textTheme
                        .displayMedium
                        ?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 44,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Text(
                    AppStrings.signupHeading2,
                    style: Theme
                        .of(context)
                        .textTheme
                        .displayMedium
                        ?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 44,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              )
          ),
          // Card with form (overlap)
          Positioned(
            bottom: -formBottomOverLap,
            top: cardTop,
            left: 0,
            right: 0,
            child: _buildFormCard(context, mediaQuery, keyboardHeight),
          ),
        ],
      ),
    );
  }


  Widget _buildHeroBackground(bool isKeyboardVisible) {
    return Image.asset(
      AppImages.ecom3,
      fit: BoxFit.cover,
    );
  }

  Widget _buildFormCard(BuildContext context, MediaQueryData mediaQuery,
      double keyboardHeight) {
    final bottomSafeArea = mediaQuery.viewPadding.bottom;
    final extraKeyboardSpace = keyboardHeight > 0 ? 24.0 : 0.0;
    final formPadding = EdgeInsets.fromLTRB(
        32, 40, 32, 32 + bottomSafeArea + extraKeyboardSpace);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 30,
                  offset: const Offset(0, -5),
                ),
              ]
          ),
          child: SingleChildScrollView(
            physics: ClampingScrollPhysics(),
            child: Padding(padding: formPadding,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.signupText,
                      style: Theme
                          .of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                          fontSize: 28
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Email Field
                    _buildInputField(
                      controller: controller.emailController,
                      label: AppStrings.authEmailFieldLabel,
                      placeHolder: AppStrings.authEmailFiledPlaceholder,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    SizedBox(height: 20),
                    _buildInputField(
                      controller: controller.phoneController,
                      label: AppStrings.phoneLabel,
                      placeHolder: AppStrings.phonePlaceholder,
                      keyboardType: TextInputType.phone,
                    ),

                    const SizedBox(height: 20),

                    Obx(() => _buildInputField(
                        controller: controller.passwordController,
                        label: AppStrings.authPasswordFieldLabel,
                        placeHolder: "••••••••••",
                        keyboardType: TextInputType.emailAddress,
                        obscureText: !controller.isPasswordVisible.value,
                        suffixIcon: GestureDetector(
                          onTap: controller.togglePasswordVisibility,
                          child: Icon(controller.isPasswordVisible.value
                              ? Icons.visibility :
                          Icons.visibility_off,
                            color: AppColors.textsecondary,
                            size: 20,
                          ),
                        )
                    ),
                    ),
                    // SizedBox(height: 20),
                    // Obx(() => _buildInputField(
                    //     controller: controller.confirmPasswordController,
                    //     label: AppStrings.confirmPasswordlabel,
                    //     placeHolder: "••••••••••",
                    //     keyboardType: TextInputType.emailAddress,
                    //     obscureText: !controller.isPasswordVisible.value,
                    //     suffixIcon: GestureDetector(
                    //       onTap: controller.togglePasswordVisibility,
                    //       child: Icon(controller.isPasswordVisible.value
                    //           ? Icons.visibility :
                    //       Icons.visibility_off,
                    //         color: AppColors.textsecondary,
                    //         size: 20,
                    //       ),
                    //     )
                    // ),
                    // ),

                    // Phone Number

                    SizedBox(height: 20),
                    // Bottom Action Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: (){
                            Get.toNamed(Routes.login);
                          },
                          child: Text(AppStrings.alreadyHaveanAccount,
                            style: Theme
                                .of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: (){
                            Get.toNamed( Routes.login);
                          },
                          child: Text(AppStrings.signInText,
                            style: Theme
                                .of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 45 + bottomSafeArea),

                  ],
                )
            ),
          ),
        ),
        // CTA Login Button (Floating at top Right)
        Obx(
          ()=> Positioned(
              top: -32,
              right: 32,
              child: GestureDetector(
                onTap: controller.isLoading.value ? null : controller.signupUser,
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.4),
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ]
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: controller.isLoading.value ? null : controller.signupUser,
                      child: Center(
                        child: controller.isLoading.value ? SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        ) : Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                ),
              )
          ),
        ),
      ],
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String placeHolder,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? icon,
    Widget? suffixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(
          color: AppColors.textprimary,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),),
        const SizedBox(height: 8,),
        Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                  color: AppColors.border,
                  width: 1.5
              ),
            ),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            decoration: InputDecoration(
              hintText: placeHolder,
              hintStyle: TextStyle(
                color: AppColors.hint,
                fontWeight: FontWeight.w400,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsetsGeometry.symmetric(
                horizontal: 0,
                vertical: 12,
              ),
              prefixIcon: icon != null ?
              Padding(padding: EdgeInsets.only(right: 12), child: icon,)
                  : null,
              prefixIconConstraints: BoxConstraints(
                minWidth: 0,
                minHeight: 0,
              ),
              suffixIcon: suffixIcon != null ?
              Padding(padding: EdgeInsets.only(left: 12), child: suffixIcon)
                  : null,
              suffixIconConstraints: BoxConstraints(
                minWidth: 0,
                minHeight: 0,
              ),
            ),
            style: TextStyle(
              color: AppColors.textprimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}



