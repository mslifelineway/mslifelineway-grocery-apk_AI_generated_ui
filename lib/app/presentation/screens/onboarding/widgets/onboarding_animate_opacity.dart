import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/presentation/controllers/onboarding_controller.dart';

class OnboardingAnimateOpacity extends StatelessWidget {
  OnboardingAnimateOpacity({super.key});

  final controller = Get.find<OnboardingController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AnimatedOpacity(
        opacity: controller.currentPage.value > 0 ? 1 : 0,
        duration: const Duration(milliseconds: 300),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: controller.currentPage.value > 0
              ? OutlinedButton(
                  key: const ValueKey('back_button'),
                  onPressed: controller.goToPreviousPage,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    side: BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Back',
                    style: TextStyle(color: AppColors.primary),
                  ),
                )
              : const SizedBox(width: 100), // Placeholder for layout
        ),
      ),
    );
  }
}
