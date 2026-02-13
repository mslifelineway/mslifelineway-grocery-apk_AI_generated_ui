import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/presentation/controllers/onboarding_controller.dart';

class OnboardingElevatedButton extends StatelessWidget {
  OnboardingElevatedButton({super.key});

  final controller = Get.find<OnboardingController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ElevatedButton(
        onPressed: controller.goToNextPage,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
        child: Text(controller.isLastPage ? 'Get Started' : 'Next'),
      ),
    );
  }
}
