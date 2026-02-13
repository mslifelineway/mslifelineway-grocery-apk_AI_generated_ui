import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../data/models/product_model.dart';
import '../../data/models/category_model.dart';
import '../../data/models/banner_model.dart';
import '../../data/models/cart_item_model.dart';
import '../../data/services/product_service.dart';
import '../../data/services/cart_service.dart';
import '../../data/services/user_service.dart';

class HomeController extends GetxController {
  // Refresh controller
  final refreshController = RefreshController();

  // UI State
  final currentTab = 0.obs;
  final currentBannerIndex = 0.obs;
  final isLoading = false.obs;
  final hasUnreadNotifications = false.obs;

  // User Data
  final userName = 'Guest'.obs;
  final deliveryAddress = 'Select Address'.obs;

  // Cart Data
  final cartCount = 0.obs;

  // Deals Timer
  final dealsTimeRemaining = const Duration(hours: 23, minutes: 59).obs;

  // Collections
  final banners = <BannerModel>[].obs;
  final categories = <CategoryModel>[].obs;
  final featuredProducts = <ProductModel>[].obs;
  final dealsOfDay = <ProductModel>[].obs;
  final recentlyViewed = <ProductModel>[].obs;
  final recommendedProducts = <ProductModel>[].obs;

  // Services
  final ProductService _productService = Get.find();
  final CartService _cartService = Get.find();
  final UserService _userService = Get.find();

  @override
  void onInit() {
    super.onInit();
    loadInitialData();
    _startDealsTimer();
  }

  Future<void> loadInitialData() async {
    isLoading.value = true;

    try {
      await Future.wait([
        loadUserData(),
        loadBanners(),
        loadCategories(),
        loadFeaturedProducts(),
        loadDealsOfDay(),
        loadRecentlyViewed(),
        loadRecommendedProducts(),
        loadCartCount(),
      ]);
    } catch (e) {
      print('Error loading initial data: $e');
    } finally {
      isLoading.value = false;
      refreshController.refreshCompleted();
    }
  }

  Future<void> refreshData() async {
    await loadInitialData();
  }

  Future<void> loadUserData() async {
    try {
      final user = await _userService.getCurrentUser();
      if (user != null) {
        userName.value = user.name;
        deliveryAddress.value = user.primaryAddress ?? 'Select Address';
      }
    } catch (e) {
      print('Error loading user data: $e');
    }
  }

  Future<void> loadBanners() async {
    try {
      final bannerList = await _productService.getBanners();
      banners.assignAll(bannerList);
    } catch (e) {
      print('Error loading banners: $e');
    }
  }

  Future<void> loadCategories() async {
    try {
      final categoryList = await _productService.getCategories();
      categories.assignAll(categoryList);
    } catch (e) {
      print('Error loading categories: $e');
    }
  }

  Future<void> loadFeaturedProducts() async {
    try {
      final products = await _productService.getFeaturedProducts();
      featuredProducts.assignAll(products);
    } catch (e) {
      print('Error loading featured products: $e');
    }
  }

  Future<void> loadDealsOfDay() async {
    try {
      final products = await _productService.getDealsOfDay();
      dealsOfDay.assignAll(products);
    } catch (e) {
      print('Error loading deals: $e');
    }
  }

  Future<void> loadRecentlyViewed() async {
    try {
      final products = await _productService.getRecentlyViewed();
      recentlyViewed.assignAll(products);
    } catch (e) {
      print('Error loading recently viewed: $e');
    }
  }

  Future<void> loadRecommendedProducts() async {
    try {
      final products = await _productService.getRecommendedProducts();
      recommendedProducts.assignAll(products);
    } catch (e) {
      print('Error loading recommendations: $e');
    }
  }

  Future<void> loadCartCount() async {
    try {
      final count = await _cartService.getCartCount();
      cartCount.value = count;
    } catch (e) {
      print('Error loading cart count: $e');
    }
  }

  Future<void> toggleFavorite(String productId) async {
    try {
      await _productService.toggleFavorite(productId);

      // Update all product lists
      _updateProductInList(featuredProducts, productId);
      _updateProductInList(dealsOfDay, productId);
      _updateProductInList(recentlyViewed, productId);
      _updateProductInList(recommendedProducts, productId);

      Get.snackbar(
        'Success',
        'Favorite updated',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update favorite',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> addToCart(ProductModel product) async {
    final unit = product.units.isNotEmpty ? product.units.first : null;
    if (unit == null) return;

    final cartItem = CartItemModel(
      id: '${product.id}_${unit.id}_${DateTime.now().millisecondsSinceEpoch}',
      productId: product.id,
      productName: product.name,
      price: product.discountedPrice * unit.priceMultiplier,
      quantity: 1,
      unitId: unit.id,
      unitName: unit.name,
      imageUrl: product.images.isNotEmpty ? product.images.first : '',
    );

    final success = await _cartService.addToCart(cartItem);

    if (success) {
      await loadCartCount();
      Get.snackbar(
        'Added to Cart',
        '${product.name} has been added to your cart',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    }
  }

  void changeTab(int index) {
    currentTab.value = index;
  }

  void _updateProductInList(RxList<ProductModel> list, String productId) {
    final index = list.indexWhere((p) => p.id == productId);
    if (index != -1) {
      final product = list[index];
      list[index] = product.copyWith(isFavorite: !product.isFavorite);
    }
  }

  void _startDealsTimer() {
    // Update deals timer every minute
    Future.delayed(const Duration(minutes: 1), () {
      if (dealsTimeRemaining.value.inMinutes > 0) {
        dealsTimeRemaining.value =
            dealsTimeRemaining.value - const Duration(minutes: 1);
        _startDealsTimer();
      }
    });
  }

  @override
  void onClose() {
    refreshController.dispose();
    super.onClose();
  }
}
