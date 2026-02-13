import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:lottie/lottie.dart';

class OnboardingPageWidget extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final bool isLottie;

  const OnboardingPageWidget({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    this.isLottie = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Image with animation
          Expanded(
            flex: 6,
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              child: isLottie
                  ? Lottie.asset(
                      image,
                      width: Get.width * 0.8,
                      fit: BoxFit.contain,
                    )
                  : Image.asset(
                      image,
                      width: Get.width * 0.8,
                      fit: BoxFit.contain,
                    ),
            ),
          ),

          // Title
          Expanded(
            flex: 2,
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              child: Text(
                title,
                style: Get.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  fontSize: 24,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          // Description
          Expanded(
            flex: 2,
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              child: Text(
                description,
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: AppColors.grey,
                  height: 1.5,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
