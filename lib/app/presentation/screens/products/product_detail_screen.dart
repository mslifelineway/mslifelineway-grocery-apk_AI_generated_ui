import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/routes/app_router.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/data/models/cart_item_model.dart';
import 'package:grocery_app/app/data/models/product_model.dart';
import 'package:grocery_app/app/data/services/cart_service.dart';
import 'package:grocery_app/app/data/services/product_service.dart';
import 'package:grocery_app/app/presentation/widgets/custom_button.dart';
import 'package:grocery_app/app/presentation/widgets/product_image_carousel.dart';
import 'package:grocery_app/app/presentation/widgets/review_card.dart';
import 'package:iconsax/iconsax.dart';

class ProductDetailScreen extends StatelessWidget {
  ProductDetailScreen({super.key, required productId});

  final ProductDetailController controller = Get.put(ProductDetailController());

  @override
  Widget build(BuildContext context) {
    final arguments = Get.arguments as Map<String, dynamic>;
    final productId = arguments['productId'];

    controller.loadProduct(productId);

    return Obx(
      () => Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Iconsax.share),
              onPressed: controller.shareProduct,
            ),
            Obx(
              () => IconButton(
                icon: Icon(
                  controller.product.value.isFavorite
                      ? Iconsax.heart5
                      : Iconsax.heart,
                  color: controller.product.value.isFavorite
                      ? Colors.red
                      : Colors.white,
                ),
                onPressed: () => controller.toggleFavorite(),
              ),
            ),
          ],
        ),
        body: controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : CustomScrollView(
                slivers: [
                  // Product images
                  SliverAppBar(
                    expandedHeight: 300,
                    flexibleSpace: FlexibleSpaceBar(
                      background: ProductImageCarousel(
                        images: controller.product.value.images,
                      ),
                    ),
                  ),

                  // Product details
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title and rating
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  controller.product.value.name,
                                  style: Get.textTheme.headlineSmall!.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(
                                    Iconsax.star1,
                                    color: Colors.amber,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${controller.product.value.rating}',
                                    style: Get.textTheme.bodyMedium!.copyWith(
                                      color: AppColors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          // Brand and SKU
                          Text(
                            'Brand: ${controller.product.value.brand}',
                            style: Get.textTheme.bodySmall!.copyWith(
                              color: AppColors.grey,
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Price and discount
                          Row(
                            children: [
                              Text(
                                '\$${controller.product.value.discountedPrice.toStringAsFixed(2)}',
                                style: Get.textTheme.headlineMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),
                              if (controller.product.value.discount > 0) ...[
                                const SizedBox(width: 8),
                                Text(
                                  '\$${controller.product.value.price.toStringAsFixed(2)}',
                                  style: Get.textTheme.headlineSmall!.copyWith(
                                    color: AppColors.grey,
                                    decoration: TextDecoration.lineThrough,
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
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '${controller.product.value.discount}% OFF',
                                    style: Get.textTheme.bodySmall!.copyWith(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),

                          const SizedBox(height: 24),

                          // Unit selection
                          _buildUnitSelection(),

                          const SizedBox(height: 24),

                          // Description
                          Text(
                            'Description',
                            style: Get.textTheme.headlineSmall!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            controller.product.value.description,
                            style: Get.textTheme.bodyLarge!.copyWith(
                              color: AppColors.grey,
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Reviews section
                          _buildReviewsSection(),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
        // Bottom add to cart bar
        bottomNavigationBar: _buildAddToCartBar(),
      ),
    );
  }

  Widget _buildUnitSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Unit',
          style: Get.textTheme.bodySmall!.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Obx(
          () => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: controller.product.value.units.map((unit) {
              return ChoiceChip(
                label: Text(unit.name),
                selected: controller.selectedUnitId.value == unit.id,
                onSelected: (selected) {
                  controller.selectedUnitId.value = unit.id;
                },
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Customer Reviews',
              style: Get.textTheme.headlineSmall!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () => Get.toNamed(
                AppRoutes.productReviews,
                arguments: {'productId': controller.product.value.id},
              ),
              child: const Text('See All'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (controller.product.value.reviews.isNotEmpty)
          ReviewCard(review: controller.product.value.reviews.first),
        const SizedBox(height: 16),
        CustomButton(
          onPressed: () => Get.toNamed(
            AppRoutes.addReview,
            arguments: {'productId': controller.product.value.id},
          ),
          label: 'Write a Review',
          variant: ButtonVariant.secondary,
        ),
      ],
    );
  }

  Widget _buildAddToCartBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Quantity selector
          Obx(
            () => Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.lightGrey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Iconsax.minus),
                    onPressed: controller.quantity.value > 1
                        ? () => controller.decreaseQuantity()
                        : null,
                  ),
                  Container(
                    width: 40,
                    alignment: Alignment.center,
                    child: Text(
                      '${controller.quantity.value}',
                      style: Get.textTheme.bodyLarge,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Iconsax.add),
                    onPressed: () => controller.increaseQuantity(),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Add to cart button
          Expanded(
            child: CustomButton(
              onPressed: () => controller.addToCart(),
              icon: Iconsax.shopping_cart,
              label: 'Add to Cart',
            ),
          ),

          const SizedBox(width: 16),

          // Buy now button
          CustomButton(
            onPressed: () => controller.buyNow(),
            label: 'Buy Now',
            variant: ButtonVariant.primary,
          ),
        ],
      ),
    );
  }
}

// Controller
class ProductDetailController extends GetxController {
  final product = ProductModel.empty().obs;
  final selectedUnitId = ''.obs;
  final quantity = 1.obs;
  final isLoading = false.obs;

  final ProductService _productService = Get.find();
  final CartService _cartService = Get.find();

  Future<void> loadProduct(String productId) async {
    isLoading.value = true;

    try {
      final loadedProduct = await _productService.getProductById(productId);
      product.value = loadedProduct;

      // Set default unit
      if (product.value.units.isNotEmpty) {
        selectedUnitId.value = product.value.units.first.id;
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load product details',
        snackPosition: SnackPosition.TOP,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void increaseQuantity() {
    quantity.value++;
  }

  void decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }

  Future<void> addToCart() async {
    // Get the selected unit
    final unit = product.value.units.firstWhere(
      (u) => u.id == selectedUnitId.value,
      orElse: () => product.value.units.first,
    );

    final cartItem = CartItemModel(
      id: '${product.value.id}_${selectedUnitId.value}',
      productId: product.value.id,
      productName: product.value.name,
      price: product.value.discountedPrice * unit.priceMultiplier,
      quantity: quantity.value,
      unitId: selectedUnitId.value,
      unitName: unit.name,
      imageUrl: product.value.images.first,
    );

    final success = await _cartService.addToCart(cartItem);

    if (success) {
      Get.snackbar(
        'Success',
        'Added to cart',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } else {
      Get.snackbar(
        'Error',
        'Failed to add to cart',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> buyNow() async {
    await addToCart();
    Get.toNamed(AppRoutes.cart);
  }

  Future<void> toggleFavorite() async {
    try {
      await _productService.toggleFavorite(product.value.id);
      product.value = product.value.copyWith(
        isFavorite: !product.value.isFavorite,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to update favorite',
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  Future<void> shareProduct() async {
    // Implement share functionality
    // You can use share_plus package
    // await Share.share('Check out ${product.value.name} on our app!');
  }

  @override
  void onClose() {
    quantity.value = 1;
    super.onClose();
  }
}
