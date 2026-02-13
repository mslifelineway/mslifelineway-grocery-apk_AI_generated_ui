import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery_app/app/core/routes/app_router.dart';
import 'package:grocery_app/app/presentation/widgets/onboarding_page_widget.dart';

class OnboardingController extends GetxController {
  // Page controller
  late PageController pageController;

  // Reactive variables
  final currentPage = 0.obs;

  // Pages data
  final List<OnboardingPageWidget> pages = const [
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
      description: 'Track your order from store to your kitchen in real-time',
    ),
  ];

  // Computed property
  bool get isLastPage => currentPage.value == pages.length - 1;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: 0);
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void goToNextPage() {
    if (!isLastPage) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      completeOnboarding();
    }
  }

  void goToPreviousPage() {
    if (currentPage.value > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void skipOnboarding() {
    completeOnboarding();
  }

  void completeOnboarding() async {
    try {
      await GetStorage().write('isFirstLaunch', false);
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      print('Error saving onboarding status: $e');
      Get.offAllNamed(AppRoutes.login);
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
