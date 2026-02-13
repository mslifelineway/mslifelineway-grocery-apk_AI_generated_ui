import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/data/models/cart_item_model.dart';
import 'package:grocery_app/app/data/models/product_model.dart';
import 'package:grocery_app/app/domain/controllers/cart_controller.dart';
import 'package:iconsax/iconsax.dart';

class AddToCartButton extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onPressed;
  final double size;
  final Color? backgroundColor;
  final Color? iconColor;
  final bool showQuantity;
  final int initialQuantity;

  const AddToCartButton({
    super.key,
    required this.product,
    this.onPressed,
    this.size = 40,
    this.backgroundColor,
    this.iconColor = Colors.white,
    this.showQuantity = false,
    this.initialQuantity = 1,
  });

  @override
  Widget build(BuildContext context) {
    if (showQuantity) {
      return _buildQuantitySelector();
    }
    return _buildAddButton();
  }

  Widget _buildAddButton() {
    return GestureDetector(
      onTap: () {
        if (onPressed != null) {
          onPressed!();
        } else {
          _addToCart();
        }
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.primary,
          borderRadius: BorderRadius.circular(size * 0.25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(
          child: Icon(Iconsax.add, color: iconColor, size: size * 0.5),
        ),
      ),
    );
  }

  Widget _buildQuantitySelector() {
    final CartController cartController = Get.find<CartController>();
    final quantity = 1.obs;

    return Obx(
      () => Container(
        height: size,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.lightGrey),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Iconsax.minus, size: 16),
              onPressed: quantity.value > 1 ? () => quantity.value-- : null,
              padding: EdgeInsets.zero,
              constraints: BoxConstraints.tightFor(
                width: size * 0.8,
                height: size,
              ),
            ),
            Container(
              width: size * 0.8,
              alignment: Alignment.center,
              child: Text('${quantity.value}', style: Get.textTheme.bodyLarge),
            ),
            IconButton(
              icon: const Icon(Iconsax.add, size: 16),
              onPressed: () => quantity.value++,
              padding: EdgeInsets.zero,
              constraints: BoxConstraints.tightFor(
                width: size * 0.8,
                height: size,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addToCart() async {
    final cartController = Get.find<CartController>();

    final cartItem = CartItemModel(
      id: '${product.id}_${DateTime.now().millisecondsSinceEpoch}',
      productId: product.id,
      productName: product.name,
      price: product.discountedPrice,
      quantity: initialQuantity,
      unitId: product.units.isNotEmpty ? product.units.first.id : 'pc',
      unitName: product.units.isNotEmpty ? product.units.first.name : 'Piece',
      imageUrl: product.images.isNotEmpty ? product.images.first : '',
    );

    final success = await cartController.addToCart(cartItem);

    if (success) {
      Get.snackbar(
        'Added to Cart',
        '${product.name} has been added to your cart',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        icon: const Icon(Iconsax.tick_circle, color: Colors.white),
      );
    }
  }
}
