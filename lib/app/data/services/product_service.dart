import 'dart:async';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery_app/app/data/models/banner_model.dart';
import 'package:grocery_app/app/data/models/category_model.dart';
import 'package:grocery_app/app/data/models/product_model.dart';
import 'package:grocery_app/app/data/services/api_service.dart';

class ProductService extends GetxService {
  final ApiService _api = Get.find();
  final GetStorage _storage = GetStorage();

  // Cache keys
  static const String cacheFeaturedProducts = 'cache_featured_products';
  static const String _cacheCategories = 'cache_categories';
  static const String _cacheBanners = 'cache_banners';
  static const String _cacheWishlist = 'cache_wishlist';

  @override
  void onInit() {
    super.onInit();
    _initCache();
  }

  Future<void> _initCache() async {
    // Initialize cache with default data if empty
    if (_storage.read(_cacheCategories) == null) {
      await _cacheCategoriesData(CategoryModel.getDefaultCategories());
    }
    if (_storage.read(_cacheBanners) == null) {
      await _cacheBannersData(BannerModel.getDefaultBanners());
    }
  }

  // ============ Categories ============
  Future<List<CategoryModel>> getCategories() async {
    try {
      // Try to get from API first
      final response = await _api.getRequest(
        '/categories',
        decoder: (data) {
          final List categories = data['categories'] ?? [];
          return categories.map((c) => CategoryModel.fromJson(c)).toList();
        },
      );

      if (response.success && response.data != null) {
        final categories = response.data!;
        await _cacheCategoriesData(categories);
        return categories;
      }
    } catch (e) {
      // Log error
      print('Error fetching categories: $e');
    }

    // Fallback to cache or default categories
    return _getCachedCategories() ?? CategoryModel.getDefaultCategories();
  }

  Future<void> _cacheCategoriesData(List<CategoryModel> categories) async {
    final categoriesJson = categories.map((c) => c.toJson()).toList();
    await _storage.write(_cacheCategories, categoriesJson);
  }

  List<CategoryModel>? _getCachedCategories() {
    final cached = _storage.read<List>(_cacheCategories);
    if (cached == null) return null;
    return cached.map((c) => CategoryModel.fromJson(c)).toList();
  }

  // ============ Banners ============
  Future<List<BannerModel>> getBanners() async {
    try {
      final response = await _api.getRequest(
        '/banners',
        decoder: (data) {
          final List banners = data['banners'] ?? [];
          return banners.map((b) => BannerModel.fromJson(b)).toList();
        },
      );

      if (response.success && response.data != null) {
        final banners = response.data!;
        await _cacheBannersData(banners);
        return banners;
      }
    } catch (e) {
      print('Error fetching banners: $e');
    }

    return _getCachedBanners() ?? BannerModel.getDefaultBanners();
  }

  Future<void> _cacheBannersData(List<BannerModel> banners) async {
    final bannersJson = banners.map((b) => b.toJson()).toList();
    await _storage.write(_cacheBanners, bannersJson);
  }

  List<BannerModel>? _getCachedBanners() {
    final cached = _storage.read<List>(_cacheBanners);
    if (cached == null) return null;
    return cached.map((b) => BannerModel.fromJson(b)).toList();
  }

  // ============ Featured Products ============
  Future<List<ProductModel>> getFeaturedProducts() async {
    try {
      final response = await _api.getRequest(
        '/products/featured',
        decoder: (data) {
          final List products = data['products'] ?? [];
          return products.map((p) => ProductModel.fromJson(p)).toList();
        },
      );

      if (response.success && response.data != null) {
        final products = response.data!;
        await _cacheFeaturedProducts(products);
        return products;
      }
    } catch (e) {
      print('Error fetching featured products: $e');
    }

    // Return cached or mock products
    return _getCachedFeaturedProducts() ?? _getMockFeaturedProducts();
  }

  Future<void> _cacheFeaturedProducts(List<ProductModel> products) async {
    final productsJson = products.map((p) => p.toJson()).toList();
    await _storage.write(cacheFeaturedProducts, productsJson);
  }

  List<ProductModel>? _getCachedFeaturedProducts() {
    final cached = _storage.read<List>(cacheFeaturedProducts);
    if (cached == null) return null;
    return cached.map((p) => ProductModel.fromJson(p)).toList();
  }

  List<ProductModel> _getMockFeaturedProducts() {
    return [
      ProductModel.getMockProduct(),
      ProductModel.getMockProduct().copyWith(
        id: '2',
        name: 'Organic Bananas',
        price: 3.99,
        discountedPrice: 2.99,
        discount: 25,
      ),
      ProductModel.getMockProduct().copyWith(
        id: '3',
        name: 'Fresh Strawberries',
        price: 6.99,
        discountedPrice: 4.99,
        discount: 28,
      ),
      ProductModel.getMockProduct().copyWith(
        id: '4',
        name: 'Avocados',
        price: 8.99,
        discountedPrice: 6.99,
        discount: 22,
      ),
    ];
  }

  // ============ Deals of the Day ============
  Future<List<ProductModel>> getDealsOfDay() async {
    try {
      final response = await _api.getRequest(
        '/products/deals',
        decoder: (data) {
          final List products = data['products'] ?? [];
          return products.map((p) => ProductModel.fromJson(p)).toList();
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      }
    } catch (e) {
      print('Error fetching deals: $e');
    }

    // Return mock deals with higher discounts
    return _getMockFeaturedProducts()
        .map(
          (p) => p.copyWith(
            discount: p.discount + 10,
            discountedPrice: p.price * 0.7,
          ),
        )
        .take(3)
        .toList();
  }

  // ============ Product by ID ============
  Future<ProductModel> getProductById(String id) async {
    try {
      final response = await _api.getRequest(
        '/products/$id',
        decoder: (data) => ProductModel.fromJson(data['product'] ?? {}),
      );

      if (response.success && response.data != null) {
        return response.data!;
      }
    } catch (e) {
      print('Error fetching product $id: $e');
    }

    // Return mock product with given ID
    return ProductModel.getMockProduct().copyWith(id: id);
  }

  // ============ Products by Category ============
  Future<List<ProductModel>> getProductsByCategory(String categoryId) async {
    try {
      final response = await _api.getRequest(
        '/products/category/$categoryId',
        decoder: (data) {
          final List products = data['products'] ?? [];
          return products.map((p) => ProductModel.fromJson(p)).toList();
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      }
    } catch (e) {
      print('Error fetching products by category: $e');
    }

    // Return mock products filtered by category
    return _getMockFeaturedProducts()
        .map((p) => p.copyWith(categoryId: categoryId))
        .toList();
  }

  // ============ Search Products ============
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      final response = await _api.getRequest(
        '/products/search',
        query: {'q': query},
        decoder: (data) {
          final List products = data['products'] ?? [];
          return products.map((p) => ProductModel.fromJson(p)).toList();
        },
      );

      if (response.success && response.data != null) {
        return response.data!;
      }
    } catch (e) {
      print('Error searching products: $e');
    }

    // Return filtered mock products
    return _getMockFeaturedProducts()
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  // ============ Recently Viewed ============
  Future<List<ProductModel>> getRecentlyViewed() async {
    // Get from local storage
    final recentlyViewed = _storage.read<List>('recently_viewed') ?? [];
    return recentlyViewed.map((p) => ProductModel.fromJson(p)).toList();
  }

  Future<void> addToRecentlyViewed(ProductModel product) async {
    final recentList = await getRecentlyViewed();
    // Remove if already exists
    recentList.removeWhere((p) => p.id == product.id);
    // Add to beginning
    recentList.insert(0, product);
    // Keep only last 10 items
    if (recentList.length > 10) {
      recentList.removeLast();
    }
    // Save to storage
    await _storage.write(
      'recently_viewed',
      recentList.map((p) => p.toJson()).toList(),
    );
  }

  // ============ Wishlist/Favorites ============
  Future<List<ProductModel>> getWishlist() async {
    final wishlist = _storage.read<List>(_cacheWishlist) ?? [];
    return wishlist.map((p) => ProductModel.fromJson(p)).toList();
  }

  Future<void> toggleFavorite(String productId) async {
    final wishlist = await getWishlist();
    final index = wishlist.indexWhere((p) => p.id == productId);

    if (index >= 0) {
      wishlist.removeAt(index);
    } else {
      // Fetch product details and add to wishlist
      try {
        final product = await getProductById(productId);
        wishlist.add(product);
      } catch (e) {
        // Add mock product if fetch fails
        wishlist.add(ProductModel.getMockProduct().copyWith(id: productId));
      }
    }

    await _storage.write(
      _cacheWishlist,
      wishlist.map((p) => p.toJson()).toList(),
    );
  }

  Future<bool> isFavorite(String productId) async {
    final wishlist = await getWishlist();
    return wishlist.any((p) => p.id == productId);
  }

  Future<dynamic> getRecommendedProducts() async {}
}
