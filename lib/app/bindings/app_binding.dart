import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery_app/app/data/services/storage_service.dart';
import '../data/services/api_service.dart';
import '../data/services/auth_service.dart';
import '../data/services/product_service.dart';
import '../data/services/cart_service.dart';
import '../data/services/user_service.dart';
import '../data/services/deep_link_service.dart';

class AppBinding implements Bindings {
  @override
  void dependencies() {
    // Initialize GetStorage first
    Get.put(GetStorage(), permanent: true);

    // Core services
    Get.put<StorageService>(StorageService(), permanent: true);
    Get.put<ApiService>(ApiService(), permanent: true);

    // App services
    Get.put<AuthService>(AuthService(), permanent: true);
    Get.put<ProductService>(ProductService(), permanent: true);
    Get.put<CartService>(CartService(), permanent: true);
    Get.put<UserService>(UserService(), permanent: true);
    Get.put<DeepLinkService>(DeepLinkService(), permanent: true);
  }
}
