import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/routes/app_router.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/domain/controllers/cart_controller.dart';
import 'package:grocery_app/app/presentation/widgets/cart_item_card.dart';
import 'package:grocery_app/app/presentation/widgets/custom_button.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lottie/lottie.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  final CartController controller = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        actions: [
          Obx(
            () => controller.cartItems.isEmpty
                ? const SizedBox()
                : IconButton(
                    icon: const Icon(Iconsax.trash),
                    onPressed: controller.showClearCartDialog,
                  ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.cartItems.isEmpty) {
          return _buildEmptyCart();
        }

        return _buildCartContent();
      }),
      bottomNavigationBar: Obx(
        () => controller.cartItems.isEmpty
            ? SizedBox.shrink()
            : _buildCartSummary(),
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/animations/empty_cart.json',
            width: 200,
            height: 200,
          ),
          const SizedBox(height: 20),
          Text(
            'Your cart is empty',
            style: Get.textTheme.headlineSmall!.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Add some delicious items',
            style: Get.textTheme.bodyLarge!.copyWith(color: AppColors.grey),
          ),
          const SizedBox(height: 30),
          CustomButton(
            onPressed: () => Get.offAllNamed(AppRoutes.home),
            label: 'Start Shopping',
          ),
        ],
      ),
    );
  }

  Widget _buildCartContent() {
    return Column(
      children: [
        Expanded(
          child: Obx(
            () => ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: controller.cartItems.length,
              itemBuilder: (context, index) {
                final item = controller.cartItems[index];
                return Dismissible(
                  key: Key(item.id),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Iconsax.trash, color: Colors.white),
                  ),
                  direction: DismissDirection.endToStart,
                  confirmDismiss: (direction) async {
                    return await controller.showDeleteDialog(item);
                  },
                  onDismissed: (direction) {
                    controller.removeFromCart(item.id);
                  },
                  child: CartItemCard(
                    item: item,
                    onQuantityChanged: (quantity) {
                      controller.updateQuantity(item.id, quantity);
                    },
                    onRemove: () {
                      controller.removeFromCart(item.id);
                    },
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCartSummary() {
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Price breakdown
          _buildPriceRow('Subtotal', controller.subtotal.value),
          _buildPriceRow('Delivery', controller.deliveryFee.value),
          _buildPriceRow('Tax', controller.tax.value),
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: Get.textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '\$${controller.total.value.toStringAsFixed(2)}',
                style: Get.textTheme.headlineMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Checkout button
          CustomButton(
            onPressed: () => Get.toNamed(AppRoutes.checkout),
            label: 'Proceed to Checkout',
          ),

          // Continue shopping
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Continue Shopping'),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, double value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label), Text('\$${value.toStringAsFixed(2)}')],
      ),
    );
  }
}
