import 'package:flutter/material.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/data/models/product_model.dart';
import 'package:grocery_app/app/presentation/widgets/add_to_cart_button.dart';
import 'package:grocery_app/app/presentation/widgets/discount_badge.dart';
import 'package:grocery_app/app/presentation/widgets/favorite_button.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product; // Changed from Product to ProductModel
  final VoidCallback onTap;
  final VoidCallback? onFavorite;
  final VoidCallback? onAddToCart;
  final bool showAddToCartButton;
  final bool showDiscountBadge;
  final bool showFavoriteButton;
  final double? width;
  final double? imageHeight;

  const ProductCard({
    super.key,
    required this.product, // Now accepts ProductModel
    required this.onTap,
    this.onFavorite,
    this.onAddToCart,
    this.showAddToCartButton = true,
    this.showDiscountBadge = true,
    this.showFavoriteButton = true,
    this.width = 160,
    this.imageHeight = 120,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product image
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: product.images.isNotEmpty
                        ? product.images.first
                        : 'https://via.placeholder.com/150',
                    width: width,
                    height: imageHeight,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: AppColors.lightGrey,
                      height: imageHeight,
                      width: width,
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.lightGrey,
                      height: imageHeight,
                      width: width,
                      child: const Icon(
                        Iconsax.gallery_slash,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),

                // Discount Badge
                if (showDiscountBadge && product.discount > 0)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: DiscountBadge(discount: product.discount, size: 36),
                  ),

                // Favorite Button
                if (showFavoriteButton && onFavorite != null)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: FavoriteButton(
                      isFavorite: product.isFavorite,
                      onPressed: onFavorite,
                      size: 32,
                      showBackground: true,
                    ),
                  ),
              ],
            ),

            // Product details
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product name
                  Text(
                    product.name,
                    style: Get.textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 4),

                  // Brand
                  Text(
                    product.brand,
                    style: Get.textTheme.bodySmall!.copyWith(
                      color: AppColors.grey,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 8),

                  // Rating
                  if (product.rating > 0)
                    Row(
                      children: [
                        const Icon(
                          Iconsax.star1,
                          color: Colors.amber,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${product.rating}',
                          style: Get.textTheme.bodySmall!.copyWith(
                            color: AppColors.grey,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '(${product.reviewCount})',
                          style: Get.textTheme.bodySmall!.copyWith(
                            color: AppColors.grey,
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(height: 8),

                  // Price and Add to Cart
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Price
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '\$${product.discountedPrice.toStringAsFixed(2)}',
                            style: Get.textTheme.headlineSmall!.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                          if (product.discount > 0)
                            Text(
                              '\$${product.price.toStringAsFixed(2)}',
                              style: Get.textTheme.bodySmall!.copyWith(
                                color: AppColors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                        ],
                      ),

                      // Add to Cart Button
                      if (showAddToCartButton)
                        AddToCartButton(
                          product: product,
                          onPressed: onAddToCart,
                          size: 36,
                        ),
                    ],
                  ),

                  // Stock status
                  if (!product.isAvailable)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Out of Stock',
                          style: Get.textTheme.bodySmall!.copyWith(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Horizontal Product Card for List Views
class HorizontalProductCard extends StatelessWidget {
  final ProductModel product; // Changed from Product to ProductModel
  final VoidCallback onTap;
  final VoidCallback? onFavorite;
  final VoidCallback? onAddToCart;

  const HorizontalProductCard({
    super.key,
    required this.product,
    required this.onTap,
    this.onFavorite,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Get.theme.cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Product image
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(12),
                  ),
                  child: CachedNetworkImage(
                    imageUrl: product.images.isNotEmpty
                        ? product.images.first
                        : 'https://via.placeholder.com/150',
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: AppColors.lightGrey,
                      width: 100,
                      height: 100,
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.lightGrey,
                      width: 100,
                      height: 100,
                      child: const Icon(Iconsax.gallery_slash),
                    ),
                  ),
                ),

                // Discount Badge
                if (product.discount > 0)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: RibbonDiscountBadge(discount: product.discount),
                  ),
              ],
            ),

            const SizedBox(width: 12),

            // Product details
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            product.name,
                            style: Get.textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (onFavorite != null)
                          FavoriteButton(
                            isFavorite: product.isFavorite,
                            onPressed: onFavorite,
                            size: 28,
                            showBackground: false,
                          ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    Text(
                      product.brand,
                      style: Get.textTheme.bodySmall!.copyWith(
                        color: AppColors.grey,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // Rating
                    if (product.rating > 0)
                      Row(
                        children: [
                          const Icon(
                            Iconsax.star1,
                            color: Colors.amber,
                            size: 12,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${product.rating}',
                            style: Get.textTheme.bodySmall!.copyWith(
                              color: AppColors.grey,
                            ),
                          ),
                        ],
                      ),

                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '\$${product.discountedPrice.toStringAsFixed(2)}',
                              style: Get.textTheme.headlineSmall!.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                            if (product.discount > 0)
                              Text(
                                '\$${product.price.toStringAsFixed(2)}',
                                style: Get.textTheme.bodySmall!.copyWith(
                                  color: AppColors.grey,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                          ],
                        ),
                        if (onAddToCart != null && product.isAvailable)
                          IconButton(
                            icon: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Iconsax.add,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                            onPressed: onAddToCart,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
