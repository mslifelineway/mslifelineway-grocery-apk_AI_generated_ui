import 'package:get/get.dart';
import 'package:grocery_app/app/core/deep_linking/deep_link_handler.dart';

class DeepLinkService extends GetxService {
  @override
  void onInit() {
    super.onInit();
    _initDeepLinks();
  }

  Future<void> _initDeepLinks() async {
    // Initialize deep link listeners
    await DeepLinkHandler.handleInitialLink();

    // You can add platform-specific deep link listeners here
    // For example, using uni_links package
    _setupDeepLinkListeners();
  }

  void _setupDeepLinkListeners() {
    // This is where you'd set up listeners for:
    // - Firebase Dynamic Links
    // - Android App Links
    // - iOS Universal Links
    // - Custom URL schemes

    // Example with uni_links:
    /*
    // Check initial link
    try {
      final initialLink = await getInitialLink();
      if (initialLink != null) {
        DeepLinkHandler.handleDeepLink(initialLink);
      }
    } catch (e) {
      print('Error getting initial link: $e');
    }

    // Listen for incoming links
    linkStream.listen((String? link) {
      if (link != null) {
        DeepLinkHandler.handleDeepLink(link);
      }
    }, onError: (err) {
      print('Error listening to links: $err');
    });
    */
  }

  // Generate deep links for sharing
  static String generateProductLink(String productId) {
    return 'groceryapp://product?id=$productId';
  }

  static String generateCategoryLink(String categoryId) {
    return 'groceryapp://category?id=$categoryId';
  }

  static String generateOrderLink(String orderId) {
    return 'groceryapp://order?id=$orderId';
  }

  static String generatePromoLink(String promoCode) {
    return 'groceryapp://promo?code=$promoCode';
  }

  static String generateDealLink(String dealId) {
    return 'groceryapp://deal?id=$dealId';
  }

  static String generateNotificationLink(String notificationId) {
    return 'groceryapp://notification?id=$notificationId';
  }
}
