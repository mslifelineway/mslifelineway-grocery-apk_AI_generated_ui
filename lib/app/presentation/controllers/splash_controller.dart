import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery_app/app/core/routes/app_router.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // 1. Check first launch
    final isFirstLaunch = GetStorage().read('isFirstLaunch') ?? true;

    // 2. Check authentication
    // final authController = Get.find<AuthController>();
    // await authController.checkAuthentication();

    // 3. Navigate after delay
    await Future.delayed(const Duration(seconds: 2));

    if (isFirstLaunch) {
      Get.offNamed(AppRoutes.onboarding);
    } else {
      // if (authController.isLoggedIn.value) {
      //   Get.offNamed(AppRoutes.home);
      // } else {
      //   Get.offNamed(AppRoutes.login);
      // }
      Get.offNamed(AppRoutes.login);
    }
  }
}
