import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/presentation/controllers/onboarding_controller.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingSmoothPageIndicator extends StatelessWidget {
  OnboardingSmoothPageIndicator({super.key});

  final controller = Get.find<OnboardingController>();

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: controller.pageController,
      count: controller.pages.length,
      effect: ExpandingDotsEffect(
        activeDotColor: AppColors.primary,
        dotHeight: 8,
        dotWidth: 8,
        expansionFactor: 3,
        dotColor: AppColors.lightGrey,
      ),
    );
  }
}
