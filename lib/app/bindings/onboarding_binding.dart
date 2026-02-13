import 'package:get/get.dart';
import 'package:grocery_app/app/presentation/controllers/onboarding_controller.dart';

class OnboardingBinding implements Bindings {
  @override
  void dependencies() {
   Get.lazyPut<OnboardingController>(() => OnboardingController());
  }
}
