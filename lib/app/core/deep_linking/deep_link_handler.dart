import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/routes/app_router.dart';

class DeepLinkHandler {
  // Singleton pattern
  static final DeepLinkHandler _instance = DeepLinkHandler._internal();
  factory DeepLinkHandler() => _instance;
  DeepLinkHandler._internal();

  // Handle incoming deep links
  static Future<void> handleDeepLink(String link) async {
    try {
      final uri = Uri.parse(link);
      print('🔗 Deep link received: $link');

      // Handle different deep link patterns
      if (uri.pathSegments.contains('product')) {
        _handleProductDeepLink(uri);
      } else if (uri.pathSegments.contains('category')) {
        _handleCategoryDeepLink(uri);
      } else if (uri.pathSegments.contains('order')) {
        _handleOrderDeepLink(uri);
      } else if (uri.pathSegments.contains('promo')) {
        _handlePromoDeepLink(uri);
      } else if (uri.pathSegments.contains('deal')) {
        _handleDealDeepLink(uri);
      } else if (uri.pathSegments.contains('notification')) {
        _handleNotificationDeepLink(uri);
      } else {
        // Default to home
        _navigateToHome();
      }
    } catch (e) {
      print('❌ Error handling deep link: $e');
      _navigateToHome();
    }
  }

  // Handle product deep links
  static void _handleProductDeepLink(Uri uri) {
    final productId =
        uri.queryParameters['id'] ??
        (uri.pathSegments.length > 1 ? uri.pathSegments[1] : null);

    if (productId != null) {
      Get.toNamed(AppRoutes.productDetail, arguments: {'productId': productId});
    } else {
      _navigateToHome();
    }
  }

  // Handle category deep links
  static void _handleCategoryDeepLink(Uri uri) {
    final categoryId =
        uri.queryParameters['id'] ??
        (uri.pathSegments.length > 1 ? uri.pathSegments[1] : null);

    if (categoryId != null) {
      Get.toNamed(
        AppRoutes.categoryProducts,
        arguments: {'categoryId': categoryId},
      );
    } else {
      Get.toNamed(AppRoutes.categories);
    }
  }

  // Handle order deep links
  static void _handleOrderDeepLink(Uri uri) {
    final orderId =
        uri.queryParameters['id'] ??
        (uri.pathSegments.length > 1 ? uri.pathSegments[1] : null);

    if (orderId != null) {
      Get.toNamed(AppRoutes.orderDetail, arguments: {'orderId': orderId});
    } else {
      Get.toNamed(AppRoutes.orders);
    }
  }

  // Handle promo deep links
  static void _handlePromoDeepLink(Uri uri) {
    final promoCode =
        uri.queryParameters['code'] ??
        (uri.pathSegments.length > 1 ? uri.pathSegments[1] : null);

    if (promoCode != null) {
      // Show promo dialog or apply promo code
      Get.dialog(
        AlertDialog(
          title: const Text('Special Offer!'),
          content: Text('Use promo code: $promoCode'),
          actions: [
            TextButton(onPressed: () => Get.back(), child: const Text('Later')),
            ElevatedButton(
              onPressed: () {
                Get.back();
                // Apply promo code
                Get.snackbar(
                  'Promo Applied',
                  'Code: $promoCode',
                  snackPosition: SnackPosition.TOP,
                );
              },
              child: const Text('Apply Now'),
            ),
          ],
        ),
      );
    }
  }

  // Handle deal deep links
  static void _handleDealDeepLink(Uri uri) {
    Get.toNamed(AppRoutes.deals);
  }

  // Handle notification deep links
  static void _handleNotificationDeepLink(Uri uri) {
    final notificationId =
        uri.queryParameters['id'] ??
        (uri.pathSegments.length > 1 ? uri.pathSegments[1] : null);

    if (notificationId != null) {
      Get.toNamed(
        AppRoutes.notificationDetail,
        arguments: {'notificationId': notificationId},
      );
    } else {
      Get.toNamed(AppRoutes.notifications);
    }
  }

  // Navigate to home
  static void _navigateToHome() {
    Get.offAllNamed(AppRoutes.home);
  }

  // Handle initial link when app starts
  static Future<void> handleInitialLink() async {
    // You can implement platform-specific initial link handling here
    // For now, just log
    print('🔗 Checking for initial deep link...');
  }

  // Handle universal links (iOS)
  static Future<void> handleUniversalLink(String link) async {
    await handleDeepLink(link);
  }

  // Handle app links (Android)
  static Future<void> handleAppLink(String link) async {
    await handleDeepLink(link);
  }
}
