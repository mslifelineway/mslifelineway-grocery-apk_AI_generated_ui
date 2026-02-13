import 'package:flutter/material.dart';
import 'package:grocery_app/app/core/routes/app_router.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/data/models/banner_model.dart';
import 'package:grocery_app/app/domain/controllers/home_controller.dart';
import 'package:grocery_app/app/presentation/widgets/banner_card.dart';
import 'package:grocery_app/app/presentation/widgets/category_card.dart';
import 'package:grocery_app/widgets/product_card.dart';
import 'package:iconsax/iconsax.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the controller from parent
    // Use GetView with HomeController instead of creating new controller
    return Scaffold(appBar: _buildAppBar(), body: _buildBody());
  }

  PreferredSizeWidget _buildAppBar() {
    // Get the controller from parent
    final HomeController controller = Get.find<HomeController>();

    return AppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => Text(_getGreeting(), style: Get.textTheme.bodySmall)),
          Obx(
            () => Text(
              controller.userName.value,
              style: Get.textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      actions: [
        Obx(
          () => Stack(
            children: [
              IconButton(
                icon: const Icon(Iconsax.notification),
                onPressed: () => Get.toNamed(AppRoutes.notifications),
              ),
              if (controller.hasUnreadNotifications.value)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
        IconButton(
          icon: const Icon(Iconsax.location),
          onPressed: () => Get.toNamed(AppRoutes.location),
        ),
      ],
    );
  }

  Widget _buildBody() {
    final HomeController controller = Get.find<HomeController>();

    return Obx(() {
      if (controller.isLoading.value && controller.featuredProducts.isEmpty) {
        return _buildLoadingShimmer();
      }

      return SmartRefresher(
        controller: controller.refreshController,
        onRefresh: controller.refreshData,
        enablePullDown: true,
        enablePullUp: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Delivery address card
              _buildDeliveryAddressCard(),

              // Promo banner carousel
              _buildPromoBanner(),

              // Categories section
              _buildCategoriesSection(),

              // Featured products
              _buildFeaturedProducts(),

              // Deals of the day
              _buildDealsOfDay(),

              // Recently viewed
              _buildRecentlyViewed(),

              // Recommended for you
              _buildRecommendedProducts(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildDeliveryAddressCard() {
    final HomeController controller = Get.find<HomeController>();

    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.addressSelection),
      child: Card(
        margin: const EdgeInsets.all(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Iconsax.location,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Deliver to',
                      style: Get.textTheme.bodySmall!.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Obx(
                      () => Text(
                        controller.deliveryAddress.value,
                        style: Get.textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Iconsax.arrow_right_3,
                size: 16,
                color: AppColors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPromoBanner() {
    final HomeController controller = Get.find<HomeController>();

    return Obx(() {
      if (controller.banners.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        children: [
          CarouselSlider.builder(
            itemCount: controller.banners.length,
            itemBuilder: (context, index, realIndex) {
              final banner = controller.banners[index];
              return BannerCard(
                banner: banner,
                onTap: () => _handleBannerTap(banner),
              );
            },
            options: CarouselOptions(
              height: 160,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 4),
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: true,
              enlargeFactor: 0.3,
              viewportFraction: 0.9,
              onPageChanged: (index, reason) {
                controller.currentBannerIndex.value = index;
              },
            ),
          ),
          const SizedBox(height: 12),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: controller.banners.asMap().entries.map((entry) {
                return Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: controller.currentBannerIndex.value == entry.key
                        ? AppColors.primary
                        : AppColors.lightGrey,
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildCategoriesSection() {
    final HomeController controller = Get.find<HomeController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Shop by Category',
                style: Get.textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () => Get.toNamed(AppRoutes.categories),
                child: Row(
                  children: [
                    Text('See All', style: TextStyle(color: AppColors.primary)),
                    const SizedBox(width: 4),
                    Icon(
                      Iconsax.arrow_right_3,
                      size: 16,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Obx(() {
          if (controller.categories.isEmpty) {
            return _buildCategoryShimmer();
          }

          return SizedBox(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.categories.length,
              itemBuilder: (context, index) {
                final category = controller.categories[index];
                return CategoryCard(
                  category: category,
                  onTap: () {
                    Get.toNamed(
                      AppRoutes.categoryProducts,
                      arguments: {'categoryId': category.id},
                    );
                  },
                );
              },
            ),
          );
        }),
      ],
    );
  }

  Widget _buildFeaturedProducts() {
    final HomeController controller = Get.find<HomeController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Featured Products',
                style: Get.textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () => Get.toNamed(AppRoutes.featuredProducts),
                child: Row(
                  children: [
                    Text('See All', style: TextStyle(color: AppColors.primary)),
                    const SizedBox(width: 4),
                    Icon(
                      Iconsax.arrow_right_3,
                      size: 16,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Obx(() {
          if (controller.isLoading.value &&
              controller.featuredProducts.isEmpty) {
            return _buildProductShimmer();
          }

          if (controller.featuredProducts.isEmpty) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Iconsax.box, size: 48, color: Colors.grey[400]),
                      const SizedBox(height: 8),
                      Text(
                        'No products available',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          return SizedBox(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.featuredProducts.length,
              itemBuilder: (context, index) {
                final product = controller.featuredProducts[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    Get.toNamed(
                      AppRoutes.productDetail,
                      arguments: {'productId': product.id},
                    );
                  },
                  onFavorite: () {
                    controller.toggleFavorite(product.id);
                  },
                  onAddToCart: () {
                    controller.addToCart(product);
                  },
                );
              },
            ),
          );
        }),
      ],
    );
  }

  Widget _buildDealsOfDay() {
    final HomeController controller = Get.find<HomeController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'Deals of the Day',
                    style: Get.textTheme.headlineSmall!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Obx(
                      () => Text(
                        _formatTimeRemaining(
                          controller.dealsTimeRemaining.value,
                        ),
                        style: Get.textTheme.bodySmall!.copyWith(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () => Get.toNamed(AppRoutes.deals),
                child: Row(
                  children: [
                    Text('See All', style: TextStyle(color: AppColors.primary)),
                    const SizedBox(width: 4),
                    Icon(
                      Iconsax.arrow_right_3,
                      size: 16,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Obx(() {
          if (controller.dealsOfDay.isEmpty) {
            return _buildProductShimmer();
          }

          return SizedBox(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.dealsOfDay.length,
              itemBuilder: (context, index) {
                final product = controller.dealsOfDay[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    Get.toNamed(
                      AppRoutes.productDetail,
                      arguments: {'productId': product.id},
                    );
                  },
                  onFavorite: () {
                    controller.toggleFavorite(product.id);
                  },
                  onAddToCart: () {
                    controller.addToCart(product);
                  },
                );
              },
            ),
          );
        }),
      ],
    );
  }

  Widget _buildRecentlyViewed() {
    final HomeController controller = Get.find<HomeController>();

    return Obx(() {
      if (controller.recentlyViewed.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recently Viewed',
                  style: Get.textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () => Get.toNamed(AppRoutes.recentlyViewed),
                  child: Row(
                    children: [
                      Text(
                        'See All',
                        style: TextStyle(color: AppColors.primary),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Iconsax.arrow_right_3,
                        size: 16,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.recentlyViewed.length,
              itemBuilder: (context, index) {
                final product = controller.recentlyViewed[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    Get.toNamed(
                      AppRoutes.productDetail,
                      arguments: {'productId': product.id},
                    );
                  },
                  onFavorite: () {
                    controller.toggleFavorite(product.id);
                  },
                  onAddToCart: () {
                    controller.addToCart(product);
                  },
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildRecommendedProducts() {
    final HomeController controller = Get.find<HomeController>();

    return Obx(() {
      if (controller.recommendedProducts.isEmpty) {
        return const SizedBox.shrink();
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recommended for You',
                  style: Get.textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () => Get.toNamed(AppRoutes.recommended),
                  child: Row(
                    children: [
                      Text(
                        'See All',
                        style: TextStyle(color: AppColors.primary),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Iconsax.arrow_right_3,
                        size: 16,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 260,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: controller.recommendedProducts.length,
              itemBuilder: (context, index) {
                final product = controller.recommendedProducts[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    Get.toNamed(
                      AppRoutes.productDetail,
                      arguments: {'productId': product.id},
                    );
                  },
                  onFavorite: () {
                    controller.toggleFavorite(product.id);
                  },
                  onAddToCart: () {
                    controller.addToCart(product);
                  },
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildLoadingShimmer() {
    return ListView(
      children: [
        const SizedBox(height: 16),
        // Address card shimmer
        Container(
          margin: const EdgeInsets.all(16),
          height: 80,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        // Banner shimmer
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          height: 160,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        const SizedBox(height: 24),
        // Category title shimmer
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(width: 150, height: 24, color: Colors.grey[300]),
        ),
        const SizedBox(height: 12),
        // Category items shimmer
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 5,
            itemBuilder: (context, index) {
              return Container(
                width: 80,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        // Product title shimmer
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(width: 150, height: 24, color: Colors.grey[300]),
        ),
        const SizedBox(height: 12),
        // Product items shimmer
        SizedBox(
          height: 260,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 3,
            itemBuilder: (context, index) {
              return Container(
                width: 160,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryShimmer() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Container(
            width: 80,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(12),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductShimmer() {
    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 3,
        itemBuilder: (context, index) {
          return Container(
            width: 160,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(12),
            ),
          );
        },
      ),
    );
  }

  void _handleBannerTap(BannerModel banner) {
    switch (banner.actionType) {
      case BannerActionType.product:
        if (banner.actionData != null &&
            banner.actionData!['product_id'] != null) {
          Get.toNamed(
            AppRoutes.productDetail,
            arguments: {'productId': banner.actionData!['product_id']},
          );
        }
        break;
      case BannerActionType.category:
        if (banner.actionData != null &&
            banner.actionData!['category_id'] != null) {
          Get.toNamed(
            AppRoutes.categoryProducts,
            arguments: {'categoryId': banner.actionData!['category_id']},
          );
        }
        break;
      case BannerActionType.url:
        if (banner.actionUrl != null) {
          // Launch URL
        }
        break;
      case BannerActionType.deeplink:
        if (banner.actionUrl != null) {
          // Handle deep link
        }
        break;
      case BannerActionType.promotion:
        if (banner.actionData != null &&
            banner.actionData!['promo_code'] != null) {
          // Apply promo code
          Get.snackbar('Promo Code', banner.actionData!['promo_code']);
        }
        break;
    }
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good morning,';
    } else if (hour < 17) {
      return 'Good afternoon,';
    } else {
      return 'Good evening,';
    }
  }

  String _formatTimeRemaining(Duration duration) {
    if (duration.isNegative) return 'Ended';

    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m left';
    } else {
      return '${minutes}m left';
    }
  }
}
