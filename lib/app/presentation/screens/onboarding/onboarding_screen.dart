import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/presentation/controllers/onboarding_controller.dart';
import 'package:grocery_app/app/presentation/screens/onboarding/widgets/onboarding_animate_opacity.dart';
import 'package:grocery_app/app/presentation/screens/onboarding/widgets/onboarding_elevated_button.dart';
import 'package:grocery_app/app/presentation/screens/onboarding/widgets/onboarding_smooth_page_indicator.dart';
import 'package:grocery_app/app/presentation/widgets/onboarding_page_widget.dart';

class OnboardingScreen extends StatelessWidget {
  OnboardingScreen({super.key});

  // Initialize controller once as a class member to avoid multiple puts
  final OnboardingController controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Skip button - Only wrap the changing part with Obx
            Align(
              alignment: Alignment.topRight,
              child: OnboardingAnimateOpacity(),
            ),

            // PageView - No need for Obx here as it's controlled by PageController
            Expanded(
              child: PageView(
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                children: const [
                  OnboardingPageWidget(
                    image: 'assets/images/mobile.png',
                    title: 'Fresh Groceries Delivered',
                    description:
                        'Get farm-fresh produce delivered to your doorstep within hours',
                  ),
                  OnboardingPageWidget(
                    image: 'assets/images/mobile.png',
                    title: 'Smart Shopping Lists',
                    description:
                        'AI-powered suggestions based on your preferences and purchase history',
                  ),
                  OnboardingPageWidget(
                    image: 'assets/images/mobile.png',
                    title: 'Real-time Tracking',
                    description:
                        'Track your order from store to your kitchen in real-time',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Page indicator - Only wrap the changing part
            OnboardingSmoothPageIndicator(),

            const SizedBox(height: 20),

            // Navigation buttons - Only wrap the button states
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back button - Only wrap opacity and onPressed with Obx
                  OnboardingAnimateOpacity(),

                  // Next/Get Started button - Only wrap text with Obx
                  OnboardingElevatedButton(),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
