import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/presentation/controllers/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    final controller = Get.put(SplashController());

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Lottie
            // Lottie.asset(
            //   'assets/animations/grocery_loading.json',
            //   width: 200,
            //   height: 200,
            // ),
            const SizedBox(height: 20),
            Text(
              'Fresh Basket',
              style: Get.textTheme.headlineLarge!.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Groceries delivered fresh',
              style: Get.textTheme.bodyMedium!.copyWith(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
